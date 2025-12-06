# async-profiler learning

### It avoids the safepoint bias problem by using the AsyncGetCallTrace API provided by HotSpot JVM to profile the Java code paths, and Linux’s perf_events to profile the native code paths.


## Good link:
Unleash the Power of Open Source Java Profilers: Comparing VisualVM, JMC, and async-profiler  
https://www.infoq.com/articles/open-source-java-profilers/

A Guide to async-profiler  
https://www.baeldung.com/java-async-profiler

Why (Most) Sampling Java Profilers Are Fucking Terrible (safe-point) 
https://psy-lob-saw.blogspot.com/2016/02/why-most-sampling-java-profilers-are.html


async-profiler 基本原理  
https://www.jianshu.com/p/3aedb19d3109

使用火焰图进行Java性能分析  
https://github.com/mz1999/blog/blob/master/docs/java-performance-analysis-with-flame-graphs.md  

CFS:  
看字节跳动容器化场景下，如何实现性能优化？

# BPF  
eBPF学习  
https://blog.csdn.net/pengdonglin137/article/details/133007266?utm_medium=distribute.pc_relevant.none-task-blog-2~default~baidujs_baidulandingword~default-16-133007266-blog-102982948.235^v43^pc_blog_bottom_relevance_base1&spm=1001.2101.3001.4242.9&utm_relevant_index=19  

Head First eBPF  
https://www.ebpf.top/post/ftrace_tools/  

ebpf深入理解和应用介绍  
https://blog.csdn.net/gengzhikui1992/article/details/105364645/  

探索eBPF：Linux内核的黑科技  
https://zhuanlan.zhihu.com/p/639999008?utm_id=0  
一文搞懂 | eBPF的来龙去脉  
https://zhuanlan.zhihu.com/p/583857576  