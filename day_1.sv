//Packed Array manipulation
module tb;
  bit [7:0]data;
  bit [3:0]upper;
  bit [3:0]lower;
  bit [7:0]reverse;

initial begin
  data = 8'b10110010;
  
  upper = data[7:4];
  lower = data[3:0];
  
  reverse = {lower,upper};
  
  for(int i = 0;i<$size(data);i++)
    begin
      reverse[i] = data[7 - i];
    end
  foreach(reverse[i])
    $display("reverse[%0d] = %0d",i,reverse[i]);
    
  
  $display("data = %b",data);
  $display("upper = %b",upper);
  $display("lower = %b",lower);
  $display("reverse = %b",reverse);
end
endmodule

  //2d Array
module tb;
  
  reg [15:0] mem[3:0] ; // **** //16 times
  
  initial begin
    
    mem[0] = 16'hABCD;
    mem[1] = 16'h1234;
    
    $display("The value of reg[0] is %h",mem[0]);
    $display("The value of reg[1] is %h",mem[1]);
    
  end
  
endmodule

module tb;
  byte mem [7:0];
  int sum;
  
  
  initial begin
    sum = 0;
    
    mem[0] = 10;
    mem[1] = 20;
    mem[2] = 30;
    mem[3] = 40;
    mem[4] = 50;
    mem[5] = 60;
    mem[6] = 70;
    mem[7] = 80;
    
    foreach(mem[i]) begin
      $display("mem[%0d] = %0d",i,mem[i]);
      sum = sum + mem[i];
    end
    $display("The value of sum is %0d",sum);
    
  end
  
endmodule
    
    // Dynamic arrays
module tb;
  int dyn_arr[];
  
  initial begin
    
    dyn_arr = new[6];
    
    foreach(dyn_arr[i]) begin
      dyn_arr[i] = (i * 10) + 10;
      $display("The value of dyn_arr[%0d] = %0d",i,dyn_arr[i]);
    end
    
    $display("The size of dyn_arr is %0d",dyn_arr.size());
    
  end
endmodule

  // Code your testbench here
// or browse Examples
// Dynamic arrays
module tb;
  int dyn_array[];
  integer i;
  int sum;
  
  initial begin
    sum =10;

    dyn_array = new[5];
    
    foreach(dyn_array[i])
            dyn_array[i] = sum + (i*10);
          
    foreach(dyn_array[i])
      $display("The value of dyn_array[%0d] = %0d",i,dyn_array[i]);
    
    
    $display("The size of dyn_array[] = %0d",$size(dyn_array));
    
    dyn_array.delete();
      $display("Delete executed");
    
    foreach(dyn_array[i])
      $display("The value of dyn_array[%0d] = %0d",i,dyn_array[i]);
    
        $display("The size of dyn_array[] = %0d",$size(dyn_array));
    
  end
endmodule
  
  // Code your testbench here
// or browse Examples
module tb;
  
  int array [] ;
  integer i;
  
  int sum;
  
  initial begin
    array = new[6];
    
    array [] = '{45, 12, 78, 23, 56, 10};
    sum = array.sum();
    
    $display("Sum of all num of array = %0d",sum);
    
    array.sort();
    
    foreach(array[i])
      $display("sort array = %p",array);
    
    array.reverse();
    
    foreach(array[i])
      $display("reverse array = %p",array);
    
  end
endmodule
    
    // Code your testbench here
// or browse Examples
// Code your testbench here
// or browse Examples
module tb;
  
  int array [] ;
  integer i;
  
  int sum;
  
  initial begin
    array = new[7];
    
//     array = '{45, 12, 78, 23, 56, 10};
    
//     sum = array.sum();
    
//     $display("Sum of all num of array = %0d",sum);
    
//     array.sort();
    
//     foreach(array[i])
//       $display("sort array[%0d] = %0d",i,array[i]);
    
//     array.reverse();
    
//       $display("reverse array = %p",array);
    
    array ='{10, 25, 30, 45, 50, 65, 70};
    
    $display("Elements that are greater than 40 is %p",array.find() with (item > 40));
    
    $display("Elements_indexes that are greater than 40 is %p",array.find_index() with (item > 40));
    
    $display("Max element in array %p",array.max());
    
    $display("Min element in array %p",array.min());
    
  end
endmodule
    
   module tb;
  
  int marks[string];
  
  initial begin
    
    marks["Ayush"] = 90;
    marks["Rahul"] = 80;
    marks["Yash"] = 70;
    
    $display("Ayush marks = %0d",marks["Ayush"]);
    $display("All entries = %p",marks);
    
  end
endmodule

    module tb;
  
  int marks[string];
  
  initial begin
    
    marks["Ayush"] = 90;
    marks["Rahul"] = 80;
    marks["Yash"] = 70;
    
    $display("Ayush marks = %0d",marks["Ayush"]);
    $display("All entries = %p",marks);
    
  end
endmodule

    // Code your testbench here
// or browse Examples
module tb;
  int marks[string];
  
  initial begin
    marks["Ayush"] = 10;
    marks["Rahul"] = 20;
    marks["Gopal"] = 30;
    
//     $display("Marks of Ayush  is = %0d",marks["Ayush"]);
    
//     $display("Marks of Rahul  is = %0d",marks["Rahul"]);
    
//     $display("Marks of Gopal  is = %0d",marks["Gopal"]);
    
    foreach(marks[name])
      $display("Student : %s,Marks: %0d",name,marks[name]);
    
    if(marks.exists("Awanish"))
      $display("Student found");
    
    else
      $display("Student not found");
    
    $display("number of element inside marks is %0d",marks.num());
    
    marks.delete("Rahul");
    
    $display("number of element inside marks is %0d",marks.num());
    
    
  end
  
endmodule

// Code your testbench here
// or browse Examples
module tb;
  int marks[string];
  
  string key;
  
  initial begin
    marks["Ayush"] = 10;
    marks["Rahul"] = 20;
    marks["Gopal"] = 30;
    
//     $display("Marks of Ayush  is = %0d",marks["Ayush"]);
    
//     $display("Marks of Rahul  is = %0d",marks["Rahul"]);
    
//     $display("Marks of Gopal  is = %0d",marks["Gopal"]);
    
//     foreach(marks[name])
//       $display("Student : %s,Marks: %0d",name,marks[name]);
    
//     if(marks.exists("Awanish"))
//       $display("Student found");
    
//     else
//       $display("Student not found");
    
//     $display("number of element inside marks is %0d",marks.num());
    
//     marks.delete("Rahul");
    
//     $display("number of element inside marks is %0d",marks.num());
    
    marks.first(key);
    $display("first key is %0s",key);
    
    marks.last(key);
    $display("last key is %0s",key);
    
    $display("length of marks is %0d",marks.num());
    
    marks["Zack"] = 40;
    
    foreach(marks[name])
      $display("Name = %s, marks is %0d",name,marks[name]);
    
    marks.last(key);
    $display("last key is %0s",key);
    
    
  end
  
endmodule

//Associate arrays
module tb;
  
  int marks[string];
  string key;
  
  initial begin
    
    marks["Ayush"] = 10;
    marks["Gopal"] = 20;
    marks["Ranu"] = 30;
    marks["Zack"] = 40;
    
    marks.first(key);
    $display("The value of key is %s is %0d",key,marks[key]);
    
    marks.next(key);
    $display("The value of key is %s is %0d",key,marks[key]);
    
    
    marks.last(key);
    $display("The value of key is %s is %0d",key,marks[key]);
    
    
    marks.prev(key);
    $display("The value of key is %s is %0d",key,marks[key]);
    
  end
endmodule


//Queue
//int q[$]; queue assignment 
//push_back -- insert in the end
//push_front -- push_front(value)
//pop_back() -- remove in the end
//pop_front() -- remove from the beginning 
//size() -- returns number of elements
//delete() -- deletes all elements

//SystemVerilog queues are especially useful for modelling FIFOs, packet buffers, and transaction storage in verification.

module tb;
  
//   int q[$];
  
//   initial begin
//     q.push_back(10);
//     q.push_back(20);
//     q.push_front(5);
    
//     $display("Queue is %p",q);
    
//     q.pop_back;
    
//     $display("Queue after pop is %p",q);
    
//     q.pop_front();
    
//     $display("Queue after another pop is %p",q);
    
//   end
  
  int q[$];
  
  initial begin
    q.push_back(10);
    q.push_back(20);
    q.push_back(30);
    q.push_front(5);
    
    $display("Queue is %p",q);
    $display("Size of Queue is %0d",q.size());
    
  end
  
endmodule

//Queue
//int q[$]; queue assignment 
//push_back -- insert in the end
//push_front -- push_front(value)
//pop_back() -- remove in the end
//pop_front() -- remove from the beginning 
//size() -- returns number of elements
//delete() -- deletes all elements

//SystemVerilog queues are especially useful for modelling FIFOs, packet buffers, and transaction storage in verification.

module tb;
  
  int q[$];
  
  initial begin
    q.push_back(10);
    q.push_back(20);
    q.push_back(30);
    q.push_back(40);
    q.push_back(50);
//     q.push_front(5);
    
    $display("Queue is %p",q);
    $display("Size of Queue is %0d",q.size);
    
//     q.pop_front();
//     q.pop_back();
    q.delete();
    
    $display("Queue is %p",q);
    $display("Size of Queue is %0d",q.size);
    
  end
  
endmodule

module tb;
  
  int q[$];
  int i;
  int x;
  
  initial begin
    
    q = '{10,20,30,40};
    
//     x = q.size();
    
//     for(i = 0;i < x;i++)
//       begin
//         $display("the values inside q[%0d] is %0d",i,q[i]);
//       end
    
    
//     $display("the values inside q[0] is %0d",q[0]);
    
//     $display("the values inside q[1] is %0d",q[1]);
    
    foreach(q[i])
      $display("the values inside q[%0d] is %0d",i,q[i]);
  end 
endmodule
    

    module tb;
  
  int q[$];
//   int sum;
//   int min;
//   int max;
  
  initial begin
    q = '{45, 12, 78, 23, 56, 10};
    
    $display("q is %p",q);
    
    q.sort();
    $display("sorted q is %p",q);
    
    q.reverse();
    $display("reverse q is %p",q);
    
    
//     $display("item > 30 is %p and there indexes are %p",q.find() with (item >30) , q.find_index() with (item > 30));
    
//     sum = q.sum();
//     min = q.min();
//     max = q.max();
    
//     $display("sum = %0d , min = %0d , max = ",sum);
    
//     $display("min value is %p, max value is %p and sum is %p",q.min(),q.max(),q.sum());
    
    
//     q.insert(2,99);
    
//     q.pop_front();
//     q.pop_back();
   
//       $display("q is %p and the size of q is %0d",q,q.size());
    
  end
endmodule
    
    
    // Code your testbench here
// or browse Examples
module tb;
  int q[$];
  int i;
  int sum;
  initial begin
    
    sum = 0;
    
    q = '{10, 20, 30, 40, 50};
    
    $display("number greater than 25 is %p and sum is %0d",q.find() with (item > 25),q.sum());
    
    for(i = 0;i < q.size();i++)
      begin
        if(q[i]>25)
          sum = sum + q[i];
        
      end
    $display("sum = %0d",sum);
        
    
  end
endmodule
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    