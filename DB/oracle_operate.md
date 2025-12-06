### check sql execution plan
https://blog.csdn.net/cudengxia6049/article/details/100458828  

SELECT *
FROM TABLE(DBMS_XPLAN.DISPLAY_CURSOR('your_sql_id', NULL, 'ALLSTATS LAST'));


### table optimize 
```
-- ① 启用行移动并收缩表
ALTER TABLE EMP ENABLE ROW MOVEMENT;
ALTER TABLE EMP SHRINK SPACE;

-- ② 重建索引
ALTER INDEX EMP_IDX REBUILD ONLINE;

-- ③ 收集统计信息
BEGIN
  DBMS_STATS.GATHER_TABLE_STATS(
    ownname          => 'SCOTT',
    tabname          => 'EMP',
    cascade          => TRUE,  -- 同时收集索引
    estimate_percent => DBMS_STATS.AUTO_SAMPLE_SIZE
  );
END;
/

-- ④ （可选）压缩表
ALTER TABLE EMP MOVE COMPRESS;

-- ⑤ （可选）验证表
ANALYZE TABLE EMP VALIDATE STRUCTURE CASCADE;



```

### 统计表中各类型数据的数量
```
SELECT COUNT(*), SUBSTR(org_id, 1, INSTR(org_id, '_') - 1) AS org_id_prefix 
FROM your_table_name GROUP BY SUBSTR(org_id, 1, INSTR(org_id, '_') - 1);
```


**ANALYZE 和 DBMS_STATS 的区别**
1. ANALYZE 命令不能正确地收集分区表的统计信息，而 DBMS_STATS 可以。
2. ANALYZE 命令不能并行收集统计信息，而 DBMS_STATS 包可以(degree => 4)。
exec dbms_stats.gather_table_stats(ownname => 'TESTZYL', tabname => 'T2', cascade => true, estimate_percent => 100, degree => 4);
3. DBMS_STATS 只能收集与CBO相关的统计信息，而与CBO无关的一些额外信息，比如行迁移/行链接的数量(CHAIN_CNT)、校验表和索引的结构信息等，DBMS_STATS包就无能为力了。
analyze table XXX list chained rows into YYY     --分析收集行迁移/行链接的数量
analyze index XXX validate structure             --分析索引的结构


### Cursor pattern
DECLARE
CURSOR del_cur IS SELECT iam_role_id FROM ROLE WHERE iam_role_id LIKE 'ORG70_role_id_%';
del_row ROLE.iam_role_id%TYPE;
i number(6);
BEGIN
OPEN del_cur;
i:= 0;
LOOP
    FETCH del_cur INTO del_row;
    EXIT WHEN del_cur%NOTFOUND;
	DELETE FROM ROLE WHERE iam_role_id=del_row;
    if i>500 then
                commit;
                i:=0;
        end if;
    i:=i+1;
END LOOP;
commit;
CLOSE del_cur;
END;
/


### Oracle清除执行计划 execution plan
**注意，这里同个sql，可能也会有不同的hash value的！会根据不同的数据量什么的，有多个plan.**
1. 更新统计数据
BEGIN
DBMS_STATS.GATHER_TABLE_STATS (
ownname => 'CA'
, tabname => 'role'
, degree => 8
,no_invalidate=> false
);
END;
/
2. 找出sql address and hash_value  
   a: select s.SQL_TEXT, s.ADDRESS, s.HASH_VALUE||'' from v$sqlarea s where s.sql_id='1234';  
   b: select * from DBA_HIST_SQL_PLAN where PLAN_HASH_VALUE='1234';
3. 清除执行计划
exec sys.dbms_shared_pool.purge('000000091FD56788,694221043','c');
**这个purge是可以清除缓存里的plan的！可以删除相关索引，然后explain for sql 查看执行计划。**
#### Oracle 从共享池删除指定SQL的执行计划 https://www.51cto.com/article/695083.html

## others
### generate awr
1.su oracle，然后进入/home/oracle主目录  
2.登陆sys用户下　　source /home/oracle/env.sh; sqlplus / as sysdba;　  
然后，再新弹出的窗口中输入 @?/rdbms/admin/awrrpt.sql   


## 查看带的参数是什么
~~~ 
select s.sql_id,
bc.position,
bc.value_string,
s.last_load_time,
bc.last_captured
from v$sql s
left join v$sql_bind_capture bc
on bc.sql_id = s.sql_id
and bc.child_number = s.child_number
where s.sql_text like 'XXX%' -- or any other method to identify the SQL statement
and s.sql_id = 'XXX' 
order by s.sql_id, bc.position;
~~~

### oracle查看执行最慢与查询次数最多的sql语句
https://blog.csdn.net/qq_16055867/article/details/115613734

### Oracle Connect by cmd learning
https://blog.csdn.net/Heoric/article/details/128906182
		
## 最近执行的SQL
```
SELECT 
    sql_id, 
    sql_text, 
    TO_CHAR(last_active_time, 'YYYY-MM-DD HH24:MI:SS') AS last_active_time
FROM 
    v$sql 
ORDER BY last_active_time DESC FETCH FIRST 10 ROWS ONLY;
```

## lock 查找 oracle死锁
https://blog.csdn.net/u014064071/article/details/125526377  
这里就是慢了，首先可以大概查询下有没锁的session
```
SELECT 
    l.session_id AS holding_session,
    s.username AS holding_user,
    s.status AS holding_status,
    o.object_name AS locked_object,
    l.locked_mode
FROM 
    v$locked_object l
JOIN 
    dba_objects o ON l.object_id = o.object_id
JOIN 
    v$session s ON l.session_id = s.sid;

```
找到被锁的表和session
```
SELECT a.username,decode(b.type,'TM','TABLE LOCK','TX','ROW LOCK',NULL) LOCK_LEVEL,  

 c.owner,c.object_name,c.object_type,  

 a.sid,a.serial#,a.terminal,a.machine,a.program,a.osuser  

FROM v$session a,v$lock b,dba_objects c  

WHERE b.sid = a.sid  

AND b.id1 = c.object_id(+)  

AND a.username is NOT Null;  

找到被锁的表，执行以下语句解锁

alter system kill session 'sid,serial#';  
```
