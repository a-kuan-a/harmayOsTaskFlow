import { Task } from '../model/Task';
import text from '@ohos.graphics.text';
import { TaskStatus } from '../model/TaskStatus';

@Entry
@Component
struct Index {
  @State message: string = 'TaskFlow';
  @State clickCount:number = 0;
  @State isImportant:boolean = false;

  // task: Task = {
  //   title: '学习 ArkTS 接口',
  //   isImportant: true,
  //   // note: "本此实现重要任务"
  // };
  @State task:Task[] = [
    {
      id:"任务一",
      title:"学习鸿蒙应用开发并完成今天的页面布局与长标题显示练习",
      isImportant: true,
      status:TaskStatus.Pending
    },{
    id:"任务二",
    title:"学习arkUI",
    isImportant: false,
    note: '渐进式学习',
    status:TaskStatus.Pending
  },{
    id:"任务三",
    title:"学习鸿蒙",
    isImportant: true,
    note: '快乐学习',
    status:TaskStatus.Completed
  }

  ]

  build() {
    Column({space:10}) {

      // 标题行
      Row({space:10}){
        Text($r('app.string.taskflow_title'))
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
        Text("历史任务")
      }
      .width("100%")
      .height("40")
      .justifyContent(FlexAlign.SpaceBetween)
      .alignItems(VerticalAlign.Center)
      .padding(12)
      .backgroundColor('#EAF2FF')

      // Text("点击次数为："+this.clickCount).fontSize(16)
      //
      // Text(this.isImportant ? '重要任务' : '普通任务').fontSize(16).onClick(()=>{
      //  this.toggleImportant()
      // })
      //
      // Text("打印任务").fontSize(16).onClick(() =>{
      //   this.printTask()
      // } )

      Row({ space: 16 }) {
        Text('总任务数：' + this.task.length)
        Text('未完成：' + this.getUncompletedTask())
      }
      .width('100%')
      .padding(12)
      .backgroundColor('#EAF2FF')

      if(this.task.length === 0){

        Text("暂无任务").fontSize(20)
        Text("添加一条任务开始今天的工作吧").fontSize(16)

      }else {
        ForEach(

          this.task,(item : Task ) =>{
          Column({space:10}){

                Row(){
                  Text(item.title)
                    .fontSize(20)
                    .layoutWeight(1)
                    .maxLines(1)
                    .textOverflow({overflow:TextOverflow.Ellipsis})

                  Text(item.isImportant ? "重要任务":"普通任务").fontSize(16).onClick(()=>{
                    this.toggleTaskImportant(item.id)
                    this.showTaskContent(item.id);
                  })
                }.width('100%')
                .alignItems(VerticalAlign.Center)

              Text(item.note ?? "暂无描述")

              Text(item.status)

                Row(){
                  Button("删除任务").width(60).onClick(( ) =>{ this.removeTask(item.id) })
                  // 查找任务
                  Button("查找目标任务").width(70).onClick(()=>{
                    this.showTaskContent(item.id)
                  })
                }
                .width("100%")
                .justifyContent(FlexAlign.End)
                .backgroundColor(Color.Yellow)

          }
          .width('100%')
          .alignItems(HorizontalAlign.Start)
          .padding(16)
          .margin({ bottom: 12 })
          .backgroundColor($r("app.color.task_card_background"))
          .borderRadius(12)
        },(item: Task) =>item.id + '-' + item.isImportant
        )
      }

      Button('清空数组').onClick(()=>{
        this.clearTask()
      })

      // 查找任务
      Button("查找不存在目标任务").onClick(()=>{
        this.showTaskContent("")
      })


    }
    .width('100%')
    .padding({ left: 16, right: 16 })
  }

  // 状态转换方法
  toggleImportant(): void {
    this.isImportant = !this.isImportant;
  }

  //接口实现测试
  printTask(): void{
    for (let i = 0; i < this.task.length; i++) {

      console.log(this.task[i].title);
      console.log(this.task[i].isImportant ? "重要":"普通");
      console.log(this.task[i].note);

    }

    }

// 清空数组
  clearTask(): void{
    this.task = [];
  }

  //删除数组方法
  removeTask(id : string ): void{

    this.task = this.task.filter((item: Task)=> item.id !== id)

  }

  printAllElement(itme : Task) : void{
    console.log(itme.id,itme.title,itme.isImportant,itme.note);
  }


  //转换任务的重要性属性
  toggleTaskImportant(id: string): void {
    //非空判断

    //转换重要性
    this.task = this.task.map((item: Task): Task => {
      if (item.id === id) {
        const updatedTask: Task = {
          id: item.id,
          title: item.title,
          isImportant: !item.isImportant,
          note: item.note,
          status:item.status
        };

        return updatedTask;
      }

      return item;
    });
  }


//查找第一个符合条件的元素
  findTask(id: string): Task | undefined {
    return this.task.find((item: Task) => item.id === id);
  }

//展示查询结果
  showTaskContent(TaskId : string ) : void{
    const  taskContent:Task|undefined = this.findTask(TaskId);
    if(taskContent ===undefined ){
      console.log("未查询到相关任务");
      return
    }
    console.log("任务名称为：",taskContent?.title);
    console.log("任务重要性等级为：",taskContent?.isImportant ?"重要":"普通");
    console.log("任务名称为：",taskContent?.note);
  }

//获取未完成的任务数量
  getUncompletedTask() : number {
    return this.task.filter((item:Task)=> item.status === TaskStatus.Pending).length;
  }



}
