a = input(' ');
b = input(' '); 
c_prev = 0;

for i = 1 : 1 :100 
     fa = (a*a)-3;
    
    fb = (b*b) - 3;
    
    c = ((a*fb)-(b*fa))/(fb-fa);
    
    fc = (c*c) - 3;
   
    error = abs((c-c_prev)/c)*100;
    
    if (error <=1)  
        break;
    end
    
     if((fa*fc)<0)
            b=c;
      else 
            a = c;
     end
     c_prev = c;
     
end

root = c;
step = i;
root 
step
