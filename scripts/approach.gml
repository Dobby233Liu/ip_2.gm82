if (argument1 < argument0)
    return max(argument1, (argument0 - argument2));
else if (argument1 > argument0)
    return min(argument1, (argument0 + argument2));
return argument1;
