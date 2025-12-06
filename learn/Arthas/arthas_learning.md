# arthas


## attach  
attach是使用sun提供JVM Attach API完成的
## debug模式 
1.应用JVM中debug，这种方式较少用，需要与应用程序一起启动  
2.类隔离的方式启动，使用了ArthasClassLoader,bootstrapClass加载SpyAPI  
![SpyAPI.png](img.png)

## 支持OGNL
Arthas会将增强执行的结果全部放在Advice实例中，主要包括增强的方法名、参数、执行结果、耗时等数据，在返回是先判断是否有OGNL表达式，如果有OGNL表达式，会执行OGNL表达式，针对OGNL设置的条件进行过滤或者数值筛选。  
主要依赖了ognl对应的jar包。  




## good link  
https://blog.bigcoder.cn/archives/a043441e    
https://juejin.cn/post/7247428110164590629  
【字节码】Java Agent 实现方法时间统计、arthas的trace命令分析 https://blog.csdn.net/qq_21383435/article/details/131028972?spm=1001.2101.3001.6661.1&utm_medium=distribute.pc_relevant_t0.none-task-blog-2%7Edefault%7EBlogCommendFromBaidu%7EPaidSort-1-131028972-blog-135068609.235%5Ev43%5Epc_blog_bottom_relevance_base5&depth_1-utm_source=distribute.pc_relevant_t0.none-task-blog-2%7Edefault%7EBlogCommendFromBaidu%7EPaidSort-1-131028972-blog-135068609.235%5Ev43%5Epc_blog_bottom_relevance_base5&utm_relevant_index=1  