"""Load Hbase.thrift as the Hbase_thrift module using thriftpy2 on import."""

from importlib.resources import files, as_file
import thriftpy2

with as_file(files(__name__) / 'Hbase.thrift') as path:
    thriftpy2.load(str(path), 'Hbase_thrift')
