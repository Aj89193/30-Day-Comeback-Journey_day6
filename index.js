const express=require('express');
const mysql=require('mysql2');


const app=express();


app.use(express.json());


const db=mysql.createConnection({
    host:"localhost",
    user:"root",
    password:"",
    database:"company_db",
    port:"3306"
})

db.connect(err=>{
    if (err) throw err;
    console.log('Database Connected')
})


// get all employees

app.get('/employees',(req,res)=>{
    db.query('SELECT name,department,salary from employees',(err,results)=>{
        try{
            res.json(results);
        }catch(err){
            console.error(err);
        }
    })
})

// get employee by department

app.get('/employee/:department',(req,res)=>{
    db.query('SELECT name,salary from employees where department=?',[department],(err,results)=>{
        try{
            res.json(result);
        }catch(err){
            console.log(err);
        }
    })
})

//add a new employee

app.post('/add/employee',(req,res)=>{
    const [name,salary,department]=req.body;
    db.query('INSERT INTO employees (name,departmenet,salary) VALUES ("","","")',[name,department,salary],(err,result)=>{
        try {
            res.send('employee added')
        } catch (err) {
            console.error(err);
        }
    })
})

app.get('/',(req,res)=>{
    res.send('It is day 6 ')
})







app.listen(3000,() => console.log('server connected'));