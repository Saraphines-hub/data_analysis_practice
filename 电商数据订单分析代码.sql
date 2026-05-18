#1.1、整体销售指标：
select count(*) from tb where `行为类型` = 'buy';    #buy行为的总订单数
select sum(`销量`) from tb where `行为类型` = 'buy';    #buy的销量之和
select sum(`售价`*`销量`) from tb where `行为类型` = 'buy';    #总销售额
select round(sum(`销量`*`售价`)/count(distinct `用户ID`),1) as `人均消费金额` from tb where `行为类型`='buy';    #人均消费金额
select round(count(*)/count(distinct `用户ID`),1) as `人均购买次数` from tb where `行为类型` = 'buy';    #人均购买次数
#1.2、品牌维度
select `品牌`,count(*) `订单数` from tb where `行为类型`='buy' group by `品牌`;   #各品牌订单数
select `品牌`,sum(`销量`) as `销量` from tb where `行为类型`='buy' group by `品牌`;   #各品牌销量
select `品牌`,sum(`销量`*`售价`) as `销售额` from tb where `行为类型`='buy' group by `品牌`;  #各品牌销售额
select `品牌` from tb where `行为类型`='buy' group by `品牌` order by sum(`销量`*`售价`) desc limit 5;    #销售额TOP5的品牌
select `品牌`,count(distinct `用户ID`) a from tb where `行为类型`='buy' group by `品牌` order by a desc limit 5;    #购买人数最多TOP5品牌
#1.3商品类别维度
select `商品类别`,sum(`销量`) as `销量` from tb where `行为类型`='buy' group by `商品类别`;    #各品类销量
select `商品类别`,sum(`销量`*`售价`) as `销售额` from tb where `行为类型`='buy' group by `商品类别`;    #各品类销售额
select `商品类别`,count(*) as `订单数` from tb where `行为类型` = 'buy' group by `商品类别`;    #各品类订单数
select `商品类别`,count(*) as `订单数`,round(count(*)/(select count(*) from tb where `行为类型` = 'buy'),2) as `各品类在总订单数的占比` from tb where `行为类型`='buy' group by `商品类别`;   #各品类在总订单数的占比
select `商品类别`,sum(`销量`) as `销量` from tb where `行为类型`='buy' group by `商品类别` order by `销量` desc limit 1;    #销量最高的品类
select `商品类别`,sum(`销量`*`售价`) as `销售额` from tb where `行为类型` = 'buy' group by `商品类别` order by `销售额` desc limit 1 ;    #销售额最高的品类
#1.4用户行为
select `行为类型`,count(*) as `行为类型分布` from tb group by `行为类型`;     #行为类型分布
select `行为类型`,count(*) as `行为类型分布`,round(count(*)/(select count(*) from tb),2) as `行为类型分布比例` from tb group by `行为类型`;    #行为类型分布比例
select `用户ID`,count(*) as `购买频次` from tb where `行为类型`='buy' group by `用户ID`;    #用户购买频次
#1.5时间趋势
select concat(month(`时间戳`),'-',day(`时间戳`)) as `每日`,count(*) as `订单数` from tb where `行为类型`='buy' group by concat(month(`时间戳`),'-',day(`时间戳`));     #每日订单数
select concat(month(`时间戳`),'-',day(`时间戳`)) as `每日`,sum(`销量`) as `销量` from tb where `行为类型`='buy' group by concat(month(`时间戳`),'-',day(`时间戳`));     #每日销量
select concat(month(`时间戳`),'-',day(`时间戳`)) as `每日`,sum(`销量`*`售价`) as `销售额` from tb where `行为类型`='buy' group by concat(month(`时间戳`),'-',day(`时间戳`));     #每日销售额
select concat(month(`时间戳`),'-',day(`时间戳`),',',hour(`时间戳`)) as `小时`,sum(`销量`) as `销量` from tb where `行为类型`='buy' group by concat(month(`时间戳`),'-',day(`时间戳`),',',hour(`时间戳`));     #每日每小时销量
select hour(`时间戳`) as `小时`,sum(`销量`) as `销量`,sum(`销量`*`售价`) as `销售额` from tb where `行为类型`='buy' group by hour(`时间戳`) order by `小时`;   # 按小时计算的销量和销售额
#1.6商品价格分析
select (case when `售价` between 0 and 2000 then '0-2000' when `售价` between 2001 and 5000 then '2000-5000' when `售价` between 5001 and 10000 then '5000-10000' else '10000+' end) `价格区间分布`,count(*) as `订单数` from tb group by `价格区间分布`;    #价格区间分布的订单数
select (case when `售价` between 0 and 2000 then '0-2000' when `售价` between 2001 and 5000 then '2000-5000' when `售价` between 5001 and 10000 then '5000-10000' else '10000+' end) `价格区间分布`,sum(`销量`) as '销量' from tb group by `价格区间分布`;    #价格区间分布的销量
select (case when `售价` between 0 and 2000 then '0-2000' when `售价` between 2001 and 5000 then '2000-5000' when `售价` between 5001 and 10000 then '5000-10000' else '10000+' end) `价格区间分布`,count(*) as `订单数`,(select count(*) from tb) as `总订单数`,round(count(*)/(select count(*) from tb),3) `各价格区间订单数在总订单数的占比` from tb group by `价格区间分布`;    #价格区间分布的订单数在总订单数中的占比
select (case when `售价` between 0 and 2000 then '0-2000' when `售价` between 2001 and 5000 then '2000-5000' when `售价` between 5001 and 10000 then '5000-10000' else '10000+' end) `价格区间分布`,sum(`销量`) as '销量',(select sum(`销量`) from tb) as `总销量`,round(sum(`销量`)/(select sum(`销量`) from tb),3) `各价格区间销量在总销量的占比` from tb group by `价格区间分布`;    #价格区间分布的销量在总销量中的占比
select `商品类别`,round(sum(`售价`)/count(*),2) as `各品类均价` from tb group by `商品类别`;     #各品类均价
#1.7热销商品
select `商品名称`,sum(`销量`) as `销量` from tb where `行为类型`='buy' group by `商品名称` order by `销量` desc limit 20;       #销量TOP20商品
select `商品名称`,sum(`销量`*`售价`) as `销售额` from tb where `行为类型`='buy' group by `商品名称` order by `销售额` desc limit 20;      #销售额TOP20商品