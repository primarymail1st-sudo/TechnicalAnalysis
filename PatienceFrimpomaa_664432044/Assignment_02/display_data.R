# AI Assistance Declaration: Prepared with OpenAI Codex on 23 November 2026 for Patience Frimpomaa (664432044). AI drafted code, documentation and test procedures. The exact underlying model version is not exposed in this session. Prompts and key responses are in Appendix_AI.md. Automated checks are recorded as assistant-run checks, not student verification. The student must independently verify calculations and accept responsibility before submission.

source('load_and_statistics.R')
stocks <- load_stock_data()
sink('output_log.txt',split=TRUE)
cat('Assistant-run reproducible output. Yahoo Finance cache; calendar year 2023.\n')
all_stats <- list()
for (symbol in names(stocks)) {
  d <- stocks[[symbol]]; s <- calculate_statistics(d)
  cat('\nSYMBOL',symbol,'\n'); print(head(d)); print(tail(d)); print(s$summary)
  all_stats[[symbol]] <- cbind(Symbol=symbol,s$summary)
  png(paste0(symbol,'_close.png'),width=1200,height=650)
  plot(d$Date,d$Close,type='l',col='navy',xlab='Date',ylab='Unadjusted close USD',main=paste(symbol,'daily close and 20 session SMA'))
  lines(d$Date,s$moving_average,col='darkorange',lwd=2)
  legend('topleft',c('Close','20 session SMA'),col=c('navy','darkorange'),lty=1,bty='n')
  dev.off()
}
write.csv(do.call(rbind,all_stats),'statistics.csv',row.names=FALSE)
print(sessionInfo()); sink()
