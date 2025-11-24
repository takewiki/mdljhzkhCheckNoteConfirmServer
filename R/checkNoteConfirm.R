
#' 处理逻辑
#'
#' @param input 输入
#' @param output 输出
#' @param session 会话
#' @param dms_token 口令
#'
#' @return 返回值
#' @export
#'
#' @examples
#' checkNote_Confirm()
checkNote_Confirm <- function(input,output,session,dms_token) {
  #获取参数
  text_checkNoteConfirm_statementNo=tsui::var_text('text_checkNoteConfirm_statementNo')
  #查询按钮

  shiny::observeEvent(input$btn_checkNoteConfirm,{

    statementNo=text_checkNoteConfirm_statementNo()


    if(statementNo==''  ){

      tsui::pop_notice("请填写对账单号")


    }else{

      data=mdljhzkhCheckNoteConfirmr::checkNoteConfirm(statementNo =  statementNo)

      tsui::pop_notice("对账单确认完成")


    }


  })



}


#' 处理逻辑
#'
#' @param input 输入
#' @param output 输出
#' @param session 会话
#' @param dms_token 口令
#'
#' @return 返回值
#' @export
#'
#' @examples
#' checkNoteConfirmServer()
checkNoteConfirmServer <- function(input,output,session,dms_token) {
  checkNote_Confirm(input = input,output = output,session = session,dms_token = dms_token)


}
