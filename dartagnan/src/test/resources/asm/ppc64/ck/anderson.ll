; ModuleID = 'benchmarks/ck/anderson.c'
source_filename = "benchmarks/ck/anderson.c"
target datalayout = "e-m:e-Fn32-i64:64-n32:64-S128-v256:256:256-v512:512:512"
target triple = "powerpc64le-unknown-linux-gnu"

%struct.ck_spinlock_anderson = type { ptr, i32, i32, i32, [44 x i8], i32 }
%struct.ck_spinlock_anderson_thread = type { i32, i32 }

@x = dso_local global i32 0, align 4
@y = dso_local global i32 0, align 4
@lock = dso_local global %struct.ck_spinlock_anderson zeroinitializer, align 8
@slots = dso_local global ptr null, align 8
@.str = private unnamed_addr constant [31 x i8] c"x == NTHREADS && y == NTHREADS\00", align 1
@.str.1 = private unnamed_addr constant [25 x i8] c"benchmarks/ck/anderson.c\00", align 1
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [11 x i8] c"int main()\00", align 1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @run(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  call void @ck_spinlock_anderson_lock(ptr noundef @lock, ptr noundef %3)
  %4 = load i32, ptr @x, align 4
  %5 = add nsw i32 %4, 1
  store i32 %5, ptr @x, align 4
  %6 = load i32, ptr @y, align 4
  %7 = add nsw i32 %6, 1
  store i32 %7, ptr @y, align 4
  %8 = load ptr, ptr %3, align 8
  call void @ck_spinlock_anderson_unlock(ptr noundef @lock, ptr noundef %8)
  ret ptr null
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_anderson_lock(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %8 = load ptr, ptr %3, align 8
  %9 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %8, i32 0, i32 1
  %10 = load i32, ptr %9, align 8
  store i32 %10, ptr %7, align 4
  %11 = load ptr, ptr %3, align 8
  %12 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %11, i32 0, i32 2
  %13 = load i32, ptr %12, align 4
  %14 = icmp ne i32 %13, 0
  br i1 %14, label %15, label %42

15:                                               ; preds = %2
  %16 = load ptr, ptr %3, align 8
  %17 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %16, i32 0, i32 5
  %18 = call zeroext i32 @ck_pr_md_load_uint(ptr noundef %17)
  store i32 %18, ptr %5, align 4
  br label %19

19:                                               ; preds = %30, %15
  %20 = load i32, ptr %5, align 4
  %21 = icmp eq i32 %20, -1
  br i1 %21, label %22, label %26

22:                                               ; preds = %19
  %23 = load ptr, ptr %3, align 8
  %24 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %23, i32 0, i32 2
  %25 = load i32, ptr %24, align 4
  store i32 %25, ptr %6, align 4
  br label %29

26:                                               ; preds = %19
  %27 = load i32, ptr %5, align 4
  %28 = add i32 %27, 1
  store i32 %28, ptr %6, align 4
  br label %29

29:                                               ; preds = %26, %22
  br label %30

30:                                               ; preds = %29
  %31 = load ptr, ptr %3, align 8
  %32 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %31, i32 0, i32 5
  %33 = load i32, ptr %5, align 4
  %34 = load i32, ptr %6, align 4
  %35 = call zeroext i1 @ck_pr_cas_uint_value(ptr noundef %32, i32 noundef zeroext %33, i32 noundef zeroext %34, ptr noundef %5)
  %36 = zext i1 %35 to i32
  %37 = icmp eq i32 %36, 0
  br i1 %37, label %19, label %38, !llvm.loop !6

38:                                               ; preds = %30
  %39 = load i32, ptr %7, align 4
  %40 = load i32, ptr %5, align 4
  %41 = urem i32 %40, %39
  store i32 %41, ptr %5, align 4
  br label %51

42:                                               ; preds = %2
  %43 = load ptr, ptr %3, align 8
  %44 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %43, i32 0, i32 5
  %45 = call zeroext i32 @ck_pr_faa_uint(ptr noundef %44, i32 noundef zeroext 1)
  store i32 %45, ptr %5, align 4
  %46 = load ptr, ptr %3, align 8
  %47 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %46, i32 0, i32 3
  %48 = load i32, ptr %47, align 8
  %49 = load i32, ptr %5, align 4
  %50 = and i32 %49, %48
  store i32 %50, ptr %5, align 4
  br label %51

51:                                               ; preds = %42, %38
  call void @ck_pr_fence_load()
  br label %52

52:                                               ; preds = %62, %51
  %53 = load ptr, ptr %3, align 8
  %54 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %53, i32 0, i32 0
  %55 = load ptr, ptr %54, align 8
  %56 = load i32, ptr %5, align 4
  %57 = zext i32 %56 to i64
  %58 = getelementptr inbounds %struct.ck_spinlock_anderson_thread, ptr %55, i64 %57
  %59 = getelementptr inbounds %struct.ck_spinlock_anderson_thread, ptr %58, i32 0, i32 0
  %60 = call zeroext i32 @ck_pr_md_load_uint(ptr noundef %59)
  %61 = icmp eq i32 %60, 1
  br i1 %61, label %62, label %63

62:                                               ; preds = %52
  call void @ck_pr_stall()
  br label %52, !llvm.loop !8

63:                                               ; preds = %52
  %64 = load ptr, ptr %3, align 8
  %65 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %64, i32 0, i32 0
  %66 = load ptr, ptr %65, align 8
  %67 = load i32, ptr %5, align 4
  %68 = zext i32 %67 to i64
  %69 = getelementptr inbounds %struct.ck_spinlock_anderson_thread, ptr %66, i64 %68
  %70 = getelementptr inbounds %struct.ck_spinlock_anderson_thread, ptr %69, i32 0, i32 0
  call void @ck_pr_md_store_uint(ptr noundef %70, i32 noundef zeroext 1)
  call void @ck_pr_fence_lock()
  %71 = load ptr, ptr %3, align 8
  %72 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %71, i32 0, i32 0
  %73 = load ptr, ptr %72, align 8
  %74 = load i32, ptr %5, align 4
  %75 = zext i32 %74 to i64
  %76 = getelementptr inbounds %struct.ck_spinlock_anderson_thread, ptr %73, i64 %75
  %77 = load ptr, ptr %4, align 8
  store ptr %76, ptr %77, align 8
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_anderson_unlock(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  call void @ck_pr_fence_unlock()
  %6 = load ptr, ptr %3, align 8
  %7 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %6, i32 0, i32 2
  %8 = load i32, ptr %7, align 4
  %9 = icmp eq i32 %8, 0
  br i1 %9, label %10, label %19

10:                                               ; preds = %2
  %11 = load ptr, ptr %4, align 8
  %12 = getelementptr inbounds %struct.ck_spinlock_anderson_thread, ptr %11, i32 0, i32 1
  %13 = load i32, ptr %12, align 4
  %14 = add i32 %13, 1
  %15 = load ptr, ptr %3, align 8
  %16 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %15, i32 0, i32 3
  %17 = load i32, ptr %16, align 8
  %18 = and i32 %14, %17
  store i32 %18, ptr %5, align 4
  br label %28

19:                                               ; preds = %2
  %20 = load ptr, ptr %4, align 8
  %21 = getelementptr inbounds %struct.ck_spinlock_anderson_thread, ptr %20, i32 0, i32 1
  %22 = load i32, ptr %21, align 4
  %23 = add i32 %22, 1
  %24 = load ptr, ptr %3, align 8
  %25 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %24, i32 0, i32 1
  %26 = load i32, ptr %25, align 8
  %27 = urem i32 %23, %26
  store i32 %27, ptr %5, align 4
  br label %28

28:                                               ; preds = %19, %10
  %29 = load ptr, ptr %3, align 8
  %30 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %29, i32 0, i32 0
  %31 = load ptr, ptr %30, align 8
  %32 = load i32, ptr %5, align 4
  %33 = zext i32 %32 to i64
  %34 = getelementptr inbounds %struct.ck_spinlock_anderson_thread, ptr %31, i64 %33
  %35 = getelementptr inbounds %struct.ck_spinlock_anderson_thread, ptr %34, i32 0, i32 0
  call void @ck_pr_md_store_uint(ptr noundef %35, i32 noundef zeroext 0)
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local signext i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i64], align 8
  %3 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  %4 = call noalias ptr @malloc(i64 noundef 24) #6
  store ptr %4, ptr @slots, align 8
  %5 = load ptr, ptr @slots, align 8
  %6 = icmp eq ptr %5, null
  br i1 %6, label %7, label %8

7:                                                ; preds = %0
  call void @exit(i32 noundef signext 1) #7
  unreachable

8:                                                ; preds = %0
  %9 = load ptr, ptr @slots, align 8
  call void @ck_spinlock_anderson_init(ptr noundef @lock, ptr noundef %9, i32 noundef zeroext 3)
  store i32 0, ptr %3, align 4
  br label %10

10:                                               ; preds = %21, %8
  %11 = load i32, ptr %3, align 4
  %12 = icmp slt i32 %11, 3
  br i1 %12, label %13, label %24

13:                                               ; preds = %10
  %14 = load i32, ptr %3, align 4
  %15 = sext i32 %14 to i64
  %16 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %15
  %17 = call signext i32 @pthread_create(ptr noundef %16, ptr noundef null, ptr noundef @run, ptr noundef null) #8
  %18 = icmp ne i32 %17, 0
  br i1 %18, label %19, label %20

19:                                               ; preds = %13
  call void @exit(i32 noundef signext 1) #7
  unreachable

20:                                               ; preds = %13
  br label %21

21:                                               ; preds = %20
  %22 = load i32, ptr %3, align 4
  %23 = add nsw i32 %22, 1
  store i32 %23, ptr %3, align 4
  br label %10, !llvm.loop !9

24:                                               ; preds = %10
  store i32 0, ptr %3, align 4
  br label %25

25:                                               ; preds = %37, %24
  %26 = load i32, ptr %3, align 4
  %27 = icmp slt i32 %26, 3
  br i1 %27, label %28, label %40

28:                                               ; preds = %25
  %29 = load i32, ptr %3, align 4
  %30 = sext i32 %29 to i64
  %31 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %30
  %32 = load i64, ptr %31, align 8
  %33 = call signext i32 @pthread_join(i64 noundef %32, ptr noundef null)
  %34 = icmp ne i32 %33, 0
  br i1 %34, label %35, label %36

35:                                               ; preds = %28
  call void @exit(i32 noundef signext 1) #7
  unreachable

36:                                               ; preds = %28
  br label %37

37:                                               ; preds = %36
  %38 = load i32, ptr %3, align 4
  %39 = add nsw i32 %38, 1
  store i32 %39, ptr %3, align 4
  br label %25, !llvm.loop !10

40:                                               ; preds = %25
  %41 = load i32, ptr @x, align 4
  %42 = icmp eq i32 %41, 3
  br i1 %42, label %43, label %47

43:                                               ; preds = %40
  %44 = load i32, ptr @y, align 4
  %45 = icmp eq i32 %44, 3
  br i1 %45, label %46, label %47

46:                                               ; preds = %43
  br label %48

47:                                               ; preds = %43, %40
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef zeroext 55, ptr noundef @__PRETTY_FUNCTION__.main) #9
  unreachable

48:                                               ; preds = %46
  %49 = load ptr, ptr @slots, align 8
  call void @free(ptr noundef %49) #8
  ret i32 0
}

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i64 noundef) #1

; Function Attrs: noreturn nounwind
declare void @exit(i32 noundef signext) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_anderson_init(ptr noundef %0, ptr noundef %1, i32 noundef zeroext %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i32 %2, ptr %6, align 4
  %8 = load ptr, ptr %5, align 8
  %9 = getelementptr inbounds %struct.ck_spinlock_anderson_thread, ptr %8, i64 0
  %10 = getelementptr inbounds %struct.ck_spinlock_anderson_thread, ptr %9, i32 0, i32 0
  store i32 0, ptr %10, align 4
  %11 = load ptr, ptr %5, align 8
  %12 = getelementptr inbounds %struct.ck_spinlock_anderson_thread, ptr %11, i64 0
  %13 = getelementptr inbounds %struct.ck_spinlock_anderson_thread, ptr %12, i32 0, i32 1
  store i32 0, ptr %13, align 4
  store i32 1, ptr %7, align 4
  br label %14

14:                                               ; preds = %30, %3
  %15 = load i32, ptr %7, align 4
  %16 = load i32, ptr %6, align 4
  %17 = icmp ult i32 %15, %16
  br i1 %17, label %18, label %33

18:                                               ; preds = %14
  %19 = load ptr, ptr %5, align 8
  %20 = load i32, ptr %7, align 4
  %21 = zext i32 %20 to i64
  %22 = getelementptr inbounds %struct.ck_spinlock_anderson_thread, ptr %19, i64 %21
  %23 = getelementptr inbounds %struct.ck_spinlock_anderson_thread, ptr %22, i32 0, i32 0
  store i32 1, ptr %23, align 4
  %24 = load i32, ptr %7, align 4
  %25 = load ptr, ptr %5, align 8
  %26 = load i32, ptr %7, align 4
  %27 = zext i32 %26 to i64
  %28 = getelementptr inbounds %struct.ck_spinlock_anderson_thread, ptr %25, i64 %27
  %29 = getelementptr inbounds %struct.ck_spinlock_anderson_thread, ptr %28, i32 0, i32 1
  store i32 %24, ptr %29, align 4
  br label %30

30:                                               ; preds = %18
  %31 = load i32, ptr %7, align 4
  %32 = add i32 %31, 1
  store i32 %32, ptr %7, align 4
  br label %14, !llvm.loop !11

33:                                               ; preds = %14
  %34 = load ptr, ptr %5, align 8
  %35 = load ptr, ptr %4, align 8
  %36 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %35, i32 0, i32 0
  store ptr %34, ptr %36, align 8
  %37 = load i32, ptr %6, align 4
  %38 = load ptr, ptr %4, align 8
  %39 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %38, i32 0, i32 1
  store i32 %37, ptr %39, align 8
  %40 = load i32, ptr %6, align 4
  %41 = sub i32 %40, 1
  %42 = load ptr, ptr %4, align 8
  %43 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %42, i32 0, i32 3
  store i32 %41, ptr %43, align 8
  %44 = load ptr, ptr %4, align 8
  %45 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %44, i32 0, i32 5
  store i32 0, ptr %45, align 8
  %46 = load i32, ptr %6, align 4
  %47 = load i32, ptr %6, align 4
  %48 = sub i32 %47, 1
  %49 = and i32 %46, %48
  %50 = icmp ne i32 %49, 0
  br i1 %50, label %51, label %57

51:                                               ; preds = %33
  %52 = load i32, ptr %6, align 4
  %53 = urem i32 -1, %52
  %54 = add i32 %53, 1
  %55 = load ptr, ptr %4, align 8
  %56 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %55, i32 0, i32 2
  store i32 %54, ptr %56, align 4
  br label %60

57:                                               ; preds = %33
  %58 = load ptr, ptr %4, align 8
  %59 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %58, i32 0, i32 2
  store i32 0, ptr %59, align 4
  br label %60

60:                                               ; preds = %57, %51
  call void @ck_pr_barrier()
  ret void
}

; Function Attrs: nounwind
declare signext i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

declare signext i32 @pthread_join(i64 noundef, ptr noundef) #4

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef zeroext, ptr noundef) #5

; Function Attrs: nounwind
declare void @free(ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i32 @ck_pr_md_load_uint(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  %4 = load ptr, ptr %2, align 8
  %5 = call i32 asm sideeffect "lwz${1:U}${1:X} $0, $1", "=r,*m,~{memory}"(ptr elementtype(i32) %4) #8, !srcloc !12
  store i32 %5, ptr %3, align 4
  %6 = load i32, ptr %3, align 4
  ret i32 %6
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i1 @ck_pr_cas_uint_value(ptr noundef %0, i32 noundef zeroext %1, i32 noundef zeroext %2, ptr noundef %3) #0 {
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  store i32 %1, ptr %6, align 4
  store i32 %2, ptr %7, align 4
  store ptr %3, ptr %8, align 8
  %10 = load ptr, ptr %5, align 8
  %11 = load i32, ptr %7, align 4
  %12 = load i32, ptr %6, align 4
  %13 = call i32 asm sideeffect "1:lwarx $0, 0, $1;cmpw  0, $0, $3;bne-  2f;stwcx. $2, 0, $1;bne-  1b;2:", "=&r,r,r,r,~{memory},~{cc}"(ptr %10, i32 %11, i32 %12) #8, !srcloc !13
  store i32 %13, ptr %9, align 4
  %14 = load i32, ptr %9, align 4
  %15 = load ptr, ptr %8, align 8
  store i32 %14, ptr %15, align 4
  %16 = load i32, ptr %9, align 4
  %17 = load i32, ptr %6, align 4
  %18 = icmp eq i32 %16, %17
  ret i1 %18
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i32 @ck_pr_faa_uint(ptr noundef %0, i32 noundef zeroext %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  %7 = load ptr, ptr %3, align 8
  %8 = load i32, ptr %4, align 4
  %9 = call { i32, i32 } asm sideeffect "1:lwarx $0, 0, $2;add $1, $3, $0;stwcx. $1, 0, $2;bne-  1b;", "=&r,=&r,r,r,~{memory},~{cc}"(ptr %7, i32 %8) #8, !srcloc !14
  %10 = extractvalue { i32, i32 } %9, 0
  %11 = extractvalue { i32, i32 } %9, 1
  store i32 %10, ptr %5, align 4
  store i32 %11, ptr %6, align 4
  %12 = load i32, ptr %5, align 4
  ret i32 %12
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_load() #0 {
  call void @ck_pr_fence_strict_load()
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_stall() #0 {
  call void asm sideeffect "or 1, 1, 1;or 2, 2, 2;", "~{memory}"() #8, !srcloc !15
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_md_store_uint(ptr noundef %0, i32 noundef zeroext %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  %5 = load ptr, ptr %3, align 8
  %6 = load i32, ptr %4, align 4
  call void asm sideeffect "stw${0:U}${0:X} $1, $0", "=*m,r,~{memory}"(ptr elementtype(i32) %5, i32 %6) #8, !srcloc !16
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_lock() #0 {
  call void @ck_pr_fence_strict_lock()
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_load() #0 {
  call void asm sideeffect "sync", "~{memory}"() #8, !srcloc !17
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_lock() #0 {
  call void asm sideeffect "sync", "~{memory}"() #8, !srcloc !18
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_unlock() #0 {
  call void @ck_pr_fence_strict_unlock()
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_unlock() #0 {
  call void asm sideeffect "sync", "~{memory}"() #8, !srcloc !19
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_barrier() #0 {
  call void asm sideeffect "", "~{memory}"() #8, !srcloc !20
  ret void
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #1 = { nounwind allocsize(0) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #2 = { noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #3 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #4 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #5 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #6 = { nounwind allocsize(0) }
attributes #7 = { noreturn nounwind }
attributes #8 = { nounwind }
attributes #9 = { cold noreturn nounwind }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 2}
!5 = !{!"Debian clang version 19.1.7 (3+b1)"}
!6 = distinct !{!6, !7}
!7 = !{!"llvm.loop.mustprogress"}
!8 = distinct !{!8, !7}
!9 = distinct !{!9, !7}
!10 = distinct !{!10, !7}
!11 = distinct !{!11, !7}
!12 = !{i64 2147723358}
!13 = !{i64 2147730104}
!14 = !{i64 2147753220}
!15 = !{i64 225586}
!16 = !{i64 2147726298}
!17 = !{i64 2147719960}
!18 = !{i64 2147721185}
!19 = !{i64 2147721387}
!20 = !{i64 272045}
