import text from '@ohos.graphics.text'
@Entry
@Component
struct  test {
  build() {
    Column({space:10}){
      Text("测试页面").backgroundColor(Color.Brown)

      Row({space:10}){
        Text("测试页面1")
        Text("测试页面2")
      }.width(300).height(400).backgroundColor(Color.Pink)
    }.width(500).height(500).backgroundColor(Color.Gray).justifyContent(FlexAlign.Start)
  }
}