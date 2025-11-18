

# 2. 读取IVWfilter.csv数据，提取exposure列的基因名字
ivw_data <- read.csv(ivw_filter_file, header = TRUE, sep = ",", check.names = FALSE)
genes_in_ivw <- unique(ivw_data$exposure)  # 提取唯一的基因名

# 3. 读取pqtl.txt文件
pqtl_data <- read.table(pqtl_file, header = TRUE, sep = "\t", check.names = FALSE)

# 4. 筛选pqtl文件中exposure列为IVWfilter.csv基因名字的行
pqtl_filtered <- pqtl_data[pqtl_data$exposure %in% genes_in_ivw, ]

