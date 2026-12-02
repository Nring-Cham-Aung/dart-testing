


void looper(int stop){
  int i = 0;
  while (i<stop) {
    print('Hello!~ $i');
    i++;
  }
}

void sumAllLoop(int i){
  int total = 0;
  int idx = 1;
  while(idx<=i){
    total+=idx;
    idx ++;
  }
  print('Total $total');
}

int total = 0;
int idx = 1;
void sumAll(int i){
  total+=idx;
  if(i==idx){
    print("Total $total");
    return;
  }
  idx ++;
  sumAll(i);
}

var printed = 0;
void printAll(int times){
  if(times == printed){
    return;
  }
  print('Printing time - $printed');
  printed++;
  printAll(times);
}


void printAll_1(int times){
  if(times==0) return;
  print('Printing time');
  printAll_1(times-1);
}




void main(){
  // sumAll(37);
  // print('-----------------');
  // sumAllLoop(37);
  printAll_1(5);
}