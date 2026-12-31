import pandas as pd
from sklearn.model_selection import train_test_split as split

dataset = pd.read_csv("dic/full.dic", delimiter = "\t", header = None, on_bad_lines='warn')
dataset_train, dataset_test = split(dataset)

dataset_train.to_csv("dic/train.dic", header = None, columns = [0,1], index = None, sep = "\t")

dataset_test.to_csv("dic/test.dic", header = None, columns = [0,1], index = None, sep = "\t")

