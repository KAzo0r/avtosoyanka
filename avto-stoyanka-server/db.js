const {Pool}=require('pg'),fs=require('fs'),path=require('path');
const file=path.join(__dirname,'..','.local','db-password.txt');
const config=process.env.DATABASE_URL?{connectionString:process.env.DATABASE_URL}:{host:'127.0.0.1',port:+(process.env.PGPORT||55443),user:process.env.PGUSER||'postgres',password:process.env.PGPASSWORD||(fs.existsSync(file)?fs.readFileSync(file,'utf8').trim():undefined),database:process.env.PGDATABASE||'stoyanka'};
module.exports={config,pool:new Pool({...config,max:8,connectionTimeoutMillis:3500})};