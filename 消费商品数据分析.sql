select * from xiaofei;
#1.消费者画像维度
select (case when `年龄`>=18 and `年龄`<25 then '18~25' when `年龄`>=26 and `年龄`<35 then '26~35' when `年龄`>=36 and `年龄`<45 then '36~45' when `年龄`>=46 and `年龄`<55 then '46~55' else '55+' end) `年龄分布`,count(*) `不同年龄段的人数` from xiaofei group by `年龄分布`;        #不同年龄段的人数
select (case when `年龄`>=18 and `年龄`<25 then '18~25' when `年龄`>=26 and `年龄`<35 then '26~35' when `年龄`>=36 and `年龄`<45 then '36~45' when `年龄`>=46 and `年龄`<55 then '46~55' else '55+' end) `年龄分布`,round(sum(`月薪`)/count(*),2) `平均月薪` from xiaofei group by `年龄分布`;        #不同年龄段的平均月薪
select (case when `年龄`>=18 and `年龄`<25 then '18~25' when `年龄`>=26 and `年龄`<35 then '26~35' when `年龄`>=36 and `年龄`<45 then '36~45' when `年龄`>=46 and `年龄`<55 then '46~55' else '55+' end) `年龄分布`,round(sum(`单次购买商品数量`)/count(*),2) `平均单次购买数量` from xiaofei group by `年龄分布`;        #不同年龄段平均单次购买量
select `性别`,count(*) `订单数` from xiaofei group by `性别`;    #男女的订单数
select `性别`,sum(`单次购买商品数量`) `总购买数量` from xiaofei group by `性别`;     #男女总购买商品数量
select `性别`,round(avg(`月薪`),2) `平均月薪` from xiaofei group by `性别`;    #男女平均月薪
select (case when `月薪`<5000 then '低' when `月薪`>=5000 and `月薪`<10000 then '中' else '高' end) `月薪分层`,count(*) `人群数量` from xiaofei group by `月薪分层`;    #各月薪的人群数量
select (case when `月薪`<5000 then '低' when `月薪`>=5000 and `月薪`<10000 then '中' else '高' end) `月薪分层`,`消费偏好`,count(*) `人群数量` from xiaofei group by `月薪分层`,`消费偏好` order by `月薪分层`;    #各月薪层次的消费偏好分布
select `消费偏好`,round(avg(`月薪`),2) `各消费偏好的平均月薪` from xiaofei group by `消费偏好`;   #各消费偏好的平均月薪
select `消费偏好`,`购物动机`,round(count(*)/(select count(*) from xiaofei)*100,3) `各消费偏好下，主要购物动机的占比` from xiaofei group by `消费偏好`,`购物动机` order by `消费偏好`;   #各消费偏好下，主要购物动机的占比
#2.商品和消费维度
select `消费领域`,count(*) `订单数` from xiaofei group by `消费领域`;    #各消费领域的订单数
select `消费领域`,sum(`单次购买商品数量`) `总购买数量` from xiaofei group by `消费领域`;     #各消费领域总购买数量
select `消费领域`,round(avg(`单次购买商品数量`),2) `平均单次购买数量` from xiaofei group by `消费领域`;   #各消费领域平均单次购买数量
select `消费领域`,round(count(*)/(select count(*) from xiaofei)*100,2) `订单数占比` from xiaofei group by `消费领域`;   #各消费领域下的订单数占比
select `消费领域`,round(sum(`单次购买商品数量`)/(select sum(`单次购买商品数量`) from xiaofei)*100,2) `购买数量占比` from xiaofei group by `消费领域`;    #各消费领域下购买数量占比
select `消费领域`,sum(`单次购买商品数量`) `购买数量` from xiaofei group by `消费领域` order by `购买数量` desc limit 3;   #购买数量最高的3个消费领域
select `消费领域`,round(avg(`月薪`),2) `平均月薪` from xiaofei group by `消费领域` order by `平均月薪` desc;    #各消费领域下的平均月薪->看哪个领域更吸引高消费人群
select `消费领域`,`支付方式`,count(*) `订单数` from xiaofei group by `消费领域`,`支付方式` order by `消费领域`;     #各消费领域下不同支付方式的订单数
#3.购物平台维度
select `购物平台`,count(*) `订单数` from xiaofei group by `购物平台`;   #各购物平台的订单数
select `购物平台`,sum(`单次购买商品数量`) `总购买数量` from xiaofei group by `购物平台`;   #各购物平台的总购买数量
select `购物平台`,round(avg(`单次购买商品数量`),2) `平均单次购买数量` from xiaofei group by `购物平台`;   #各平台平均单次购买数量
select `购物平台`,round(count(*)/(select count(*) from xiaofei)*100,2) `订单数占比` from xiaofei group by `购物平台`;    #各平台的订单数占比
select `购物平台`,count(*) `订单数` from xiaofei group by `购物平台` order by `订单数` desc limit 3;    #订单数最高的三个平台
select `购物平台`,round(sum((case when `优惠券获取情况` in ('免费赠品有优惠券','折扣优惠','有优惠券','满减优惠') then 1 else 0 end))/count(*)*100,2) `优惠券使用率` from xiaofei group by `购物平台`;    #各平台的优惠券使用率
select `购物平台`,`消费领域`,`排名` from (select `购物平台`,`消费领域`,dense_rank() over (partition by `购物平台` order by count(*) desc) `排名` from xiaofei group by `购物平台`,`消费领域`) a where `排名`<=3;     #各平台前三的消费领域
select `购物平台`,round(avg(`月薪`),3) `平均月薪` from xiaofei group by `购物平台`;    #各平台的消费者月薪水平
#4.支付方式维度
select `支付方式`,count(*) `订单数` from xiaofei group by `支付方式`;   #各支付方式的订单数
select `支付方式`,sum(`单次购买商品数量`) `总购买数量` from xiaofei group by `支付方式`;   #利用各支付方式的总购买数量
select `支付方式`,round(sum(`单次购买商品数量`)/count(*),2) `平均单次购买数量` from xiaofei group by `支付方式`;   #利用各支付方式的平均单次购买数量
select `消费者姓名`,`月薪`,`支付方式` from xiaofei where `月薪`>10000;    #高收入人群偏好的支付方式
select `支付方式`,round(sum(case when `优惠券获取情况` in ('免费赠品有优惠券','折扣优惠','有优惠券','满减优惠') then 1 else 0 end)/count(*)*100,2) `优惠券使用率` from xiaofei group by `支付方式`;   #各支付方式的优惠券使用率
#5.用户行为维度
select `购物动机`,count(*) `订单数` from xiaofei group by `购物动机`;    #不同购物动机的订单数
select `购物动机`,round(sum(`单次购买商品数量`)/count(*),2) `平均购买数量` from xiaofei group by `购物动机`;   #不同购物动机的平均购买数量
select `购物动机`,round(avg(`月薪`),2) `平均月薪` from xiaofei group by `购物动机`;     #不同购物动机的平均月薪
select `购物动机`,`消费领域`,`消费排名` from (select `购物动机`,`消费领域`,dense_rank() over(partition by `购物动机` order by count(*) desc) `消费排名` from xiaofei group by `购物动机`,`消费领域` order by `购物动机`) a where `消费排名`<=3;     #不同购物动机下前三的消费领域
#6.优惠券分析维度
select (case when `优惠券获取情况`='免费赠品有优惠券' or `优惠券获取情况`='折扣优惠' or `优惠券获取情况`='有优惠券' or `优惠券获取情况`='满减优惠' then '有券' else '无券' end) `优惠券情况`,count(*) `订单数` from xiaofei group by `优惠券情况`;   #有券和无券的订单数
select (case when `优惠券获取情况`='免费赠品有优惠券' or `优惠券获取情况`='折扣优惠' or `优惠券获取情况`='有优惠券' or `优惠券获取情况`='满减优惠' then '有券' else '无券' end) `优惠券情况`,sum(`单次购买商品数量`) `总购买数量` from xiaofei group by `优惠券情况`;     #有无消费券的总购买数量
select (case when `优惠券获取情况`='免费赠品有优惠券' or `优惠券获取情况`='折扣优惠' or `优惠券获取情况`='有优惠券' or `优惠券获取情况`='满减优惠' then '有券' else '无券' end) `优惠券情况`,round(sum(`单次购买商品数量`)/count(*),2) `平均购买数量` from xiaofei group by `优惠券情况`;    #有无优惠券的平均购买数量
select (case when `优惠券获取情况`='免费赠品有优惠券' or `优惠券获取情况`='折扣优惠' or `优惠券获取情况`='有优惠券' or `优惠券获取情况`='满减优惠' then '有券' else '无券' end) `优惠券情况`,round(avg(`月薪`),2) `平均月薪` from xiaofei group by `优惠券情况`;       #有无优惠券人群的平均月薪
select `优惠券获取情况`,count(*) `订单数`,round(count(*)/(select count(*) from xiaofei)*100,2) `占比` from xiaofei group by `优惠券获取情况`;    #各优惠券类型的订单数和占比
select `优惠券获取情况`,`消费领域`,`人数` from (select `优惠券获取情况`,`消费领域`,count(*) `人数`,dense_rank() over (partition by `优惠券获取情况` order by count(*) desc) `排名` from xiaofei group by `优惠券获取情况`,`消费领域`) a where `排名`<=3 and `优惠券获取情况` not in ('免费赠品','无优惠券');     #使用优惠券人群的前三消费领域
select `优惠券获取情况`,`购物平台`,`人数` from (select `优惠券获取情况`,`购物平台`,count(*) `人数`,dense_rank() over(partition by `优惠券获取情况` order by count(*) desc) `排名` from xiaofei group by `优惠券获取情况`,`购物平台`) a where `排名`<=3 and `优惠券获取情况` not in ('免费赠品','无优惠券');      #使用优惠券人群的前三购物平台
select (case when `月薪`>=2000 and `月薪`<5000 then '低收入' when `月薪`>=5000 and `月薪`<10000 then '中收入' else '高收入' end) `薪资情况`,(case when `优惠券获取情况`='免费赠品有优惠券' or `优惠券获取情况`='折扣优惠' or `优惠券获取情况`='有优惠券' or `优惠券获取情况`='满减优惠' then '有券' else '无券' end) `优惠券情况`,round(count(*)/(select count(*) from xiaofei where `月薪`>10000)*100,2) `占比` from xiaofei group by `优惠券情况`,`薪资情况` having `薪资情况`='高收入';    #高收入人群使用优惠券的比例