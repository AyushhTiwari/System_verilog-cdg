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
    
    
    
    
    