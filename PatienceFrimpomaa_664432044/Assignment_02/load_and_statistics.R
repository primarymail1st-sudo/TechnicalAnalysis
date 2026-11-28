# AI Assistance Declaration: Prepared with OpenAI Codex on 23 November 2026 for Patience Frimpomaa (664432044). AI drafted code, documentation and test procedures. The exact underlying model version is not exposed in this session. Prompts and key responses are in Appendix_AI.md. Automated checks are recorded as assistant-run checks, not student verification. The student must independently verify calculations and accept responsibility before submission.

# Run from the Assignment_02 directory.
load_stock_data <- function(portfolio_file='portfolio.txt', from=as.Date('2023-01-01'), to=as.Date('2024-01-01'), use_cache=TRUE) {
  if (!requireNamespace('quantmod',quietly=TRUE)) stop('Install quantmod first')
  symbols <- unique(trimws(readLines(portfolio_file,warn=FALSE)))
  symbols <- symbols[nzchar(symbols)]
  if (!length(symbols) || any(!grepl('^[A-Z0-9.^=-]+$',symbols))) stop('Invalid portfolio')
  if (from>=to) stop('from must be before to; to is exclusive')
  dir.create('data',showWarnings=FALSE)
  result <- setNames(vector('list',length(symbols)),symbols)
  for (symbol in symbols) {
    file <- file.path('data',paste0(symbol,'.csv'))
    if (use_cache && file.exists(file)) {
      d <- read.csv(file); d$Date <- as.Date(d$Date)
      d <- d[d$Date>=from & d$Date<to,]
      if (!nrow(d)) stop('Cache has no rows in requested period; use_cache=FALSE to download')
    } else {
      x <- tryCatch(quantmod::getSymbols(symbol,src='yahoo',from=from,to=to,auto.assign=FALSE), error=function(e) stop(paste(symbol,conditionMessage(e))))
      d <- data.frame(Date=as.Date(zoo::index(x)),Open=as.numeric(quantmod::Op(x)),High=as.numeric(quantmod::Hi(x)),Low=as.numeric(quantmod::Lo(x)),Close=as.numeric(quantmod::Cl(x)),Volume=as.numeric(quantmod::Vo(x)),Adjusted=as.numeric(quantmod::Ad(x)))
      d <- d[order(d$Date),]; write.csv(d,file,row.names=FALSE)
    }
    if (anyDuplicated(d$Date) || any(!is.finite(d$Close))) stop('Invalid downloaded close series')
    result[[symbol]] <- d
  }
  result
}

calculate_statistics <- function(stock, period=20L) {
  x <- stock$Close
  if (!is.numeric(x) || !length(x) || any(!is.finite(x))) stop('Close must be nonempty finite numeric')
  if (length(period)!=1 || !is.finite(period) || period<1 || period!=floor(period)) stop('Invalid moving average period')
  # Statistical mode is not base::mode, which reports a storage type.
  frequencies <- table(x); max_n <- max(frequencies)
  modes <- if (max_n==1) NA_real_ else as.numeric(names(frequencies)[frequencies==max_n])
  moving <- rep(NA_real_,length(x))
  if (length(x)>=period) for (i in period:length(x)) moving[i] <- mean(x[(i-period+1):i])
  list(summary=data.frame(Observations=length(x),Mean=mean(x),Mode=paste(modes,collapse='; '),Median=median(x),SampleSD=if(length(x)>1) sd(x) else NA_real_),moving_average=moving)
}
