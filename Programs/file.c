#include <stdio.h>

int main(void) {
	int Binary_search(A[i], Lb, Ub, item) {
		Low - Lb ; High = Ub;
		mid - (Low + High)/2;
		while(Low <= High) {
			mid = Low + (High - Low)/2;
			if (item < A[mid]) {
				High = mid - 1;
			}
			else if (item > A[mid]) {
				Low = mid -1;
			}
			else {
				return mid;
			}
		}
	}
}