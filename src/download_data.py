import shutil, glob, kagglehub

path = kagglehub.dataset_download("olistbr/brazilian-ecommerce")
print("Downloaded to:", path)

for f in glob.glob(path + "/*.csv"):
    shutil.copy(f, "data/raw/")
print("Copied CSVs into data/raw")