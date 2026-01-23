//配合创建事件中添加的paused变量来控制系统进程，被移到哪了，
//作为GUI的结束、暂停等等逻辑都不由GI管，由GUI管
//实际上只有结束实现了，暂停并没有实现在GUI中
//if !paused exit;paused_button();