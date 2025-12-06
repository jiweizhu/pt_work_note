# Cassandra

## case
1. a table delete 200K data and contains 300 records, query all is very slow!! 
used below cmd, but not works.
   nodetool compact <keyspace> <table>
   nodetool flush <keyspace> <table>
   nodetool cleanup
   nodetool repair <keyspace> <table>, 注意最正确是多个node都要各自去执行。

finally, drop and rebuild table, it works!
Refer link: Cassandra import/export CSV: https://www.jianshu.com/p/e41d53f7ade7

## nodetool
1. TRACING ON;
   SELECT * FROM your_keyspace.your_table WHERE your_condition;

2. SELECT * FROM system_traces.sessions;
   SELECT * FROM system_traces.events;


## Cassandra 3.x官方文档_数据库内部
https://blog.csdn.net/qq_32523587/article/details/54356557?utm_medium=distribute.pc_relevant.none-task-blog-2~default~baidujs_baidulandingword~default-0-54356557-blog-122414783.235^v43^pc_blog_bottom_relevance_base5&spm=1001.2101.3001.4242.1&utm_relevant_index=1  
Cassandra 系列文章共四篇  https://xie.infoq.cn/article/7adee8c6cdb87d540f7e884c2  
