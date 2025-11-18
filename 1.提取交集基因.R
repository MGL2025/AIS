setwd("D:/3.AIS/5.MR/12.eqtl数据和疾病的MR分析/01.提取交集基因")  # 设置工作目录路径

# 1. 设置文件路径
ivw_filter_file <- "IntersectionGenes.csv"  # 结果文件
pqtl_file <- "eqtl.txt"             # pqtl文件

# 2. 读取IntersectionGenes.csv数据，提取Gene列的基因名字
ivw_data <- read.csv(ivw_filter_file, header = TRUE, sep = ",", check.names = FALSE)
genes_in_ivw <- unique(ivw_data$Gene)  # 提取唯一的基因名

# 3. 读取pqtl.txt文件
pqtl_data <- read.table(pqtl_file, header = TRUE, sep = "\t", check.names = FALSE)

# 4. 筛选pqtl文件中exposure列为IntersectionGenes.csv基因名字的行
pqtl_filtered <- pqtl_data[pqtl_data$exposure %in% genes_in_ivw, ]

# 5. 输出筛选后的结果到新的文件
write.table(pqtl_filtered, file = "eqtl_filtered.txt", sep = "\t", row.names = FALSE, quote = FALSE)


