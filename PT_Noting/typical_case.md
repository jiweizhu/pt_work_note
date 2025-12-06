# 典型case
### 2023
## 6. 重要问题难点、方法，如何去抓到个别的timeout问题。
    a.加大traffic,容易重现
    b.arthas trace '#cost> XXX'
## 1. **Idv44: Upload images size**  
    ？check if pod tcp failed a lot  
    Request Upload size check;  
    IO volumn;  
    NIO;
## 2. **Prov08_queryByban**  
   dbquery 分裂多线程查询, **problem**: thread starving problem?!
## 3. **hibernate query cache but commit every time**
   uses org.springframework.data.repository method: T findOne(ID var1);, not uses native sql.  
## 4. **is worth to build index in table?**
    a. 如果区分度很低，那得看具体线上应用；  
    b.
## 5. spring @Trasactional  
thread will hold the db connection till the method is finished.
Note: if only read 
## 底线========



# ==========
## 典型框架
spring dispatcher: match to choose many apis  
spring aop/advice: call path  
log4j  
netty    
通过字节码分析JDK8中Lambda表达式编译及执行机制



# ===========

![typical_cases.png](img.png)








