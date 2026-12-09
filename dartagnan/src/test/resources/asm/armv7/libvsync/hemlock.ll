; ModuleID = '/opt/libvsync/test/spinlock/hemlock.c'
source_filename = "/opt/libvsync/test/spinlock/hemlock.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.hemlock_s = type { %struct.vatomicptr_s, [124 x i8] }
%struct.vatomicptr_s = type { ptr }
%struct.hem_node_s = type { %struct.vatomicptr_s, [124 x i8] }

@g_cs_x = internal global i32 0, align 4
@g_cs_y = internal global i32 0, align 4
@.str = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1
@.str.1 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/test/include/test/boilerplate/lock.h\00", align 1
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (4 + 1 + 0)\00", align 1
@lock = dso_local global %struct.hemlock_s { %struct.vatomicptr_s zeroinitializer, [124 x i8] undef }, align 128
@nodes = dso_local global [4 x %struct.hem_node_s] zeroinitializer, align 128

; Function Attrs: noinline nounwind optnone
define dso_local void @init() #0 {
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local void @post() #0 {
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local void @fini() #0 {
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local void @cs() #0 {
  %1 = load i32, ptr @g_cs_x, align 4
  %2 = add i32 %1, 1
  store i32 %2, ptr @g_cs_x, align 4
  %3 = load i32, ptr @g_cs_y, align 4
  %4 = add i32 %3, 1
  store i32 %4, ptr @g_cs_y, align 4
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local void @check() #0 {
  %1 = load i32, ptr @g_cs_x, align 4
  %2 = load i32, ptr @g_cs_y, align 4
  %3 = icmp eq i32 %1, %2
  br i1 %3, label %4, label %5

4:                                                ; preds = %0
  br label %6

5:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 117, ptr noundef @__PRETTY_FUNCTION__.check) #4
  unreachable

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4
  %8 = icmp eq i32 %7, 5
  br i1 %8, label %9, label %10

9:                                                ; preds = %6
  br label %11

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 118, ptr noundef @__PRETTY_FUNCTION__.check) #4
  unreachable

11:                                               ; preds = %9
  ret void
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca [4 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  call void @init()
  store i32 0, ptr %3, align 4
  br label %5

5:                                                ; preds = %14, %0
  %6 = load i32, ptr %3, align 4
  %7 = icmp ult i32 %6, 4
  br i1 %7, label %8, label %17

8:                                                ; preds = %5
  %9 = load i32, ptr %3, align 4
  %10 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %9
  %11 = load i32, ptr %3, align 4
  %12 = inttoptr i32 %11 to ptr
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #5
  br label %14

14:                                               ; preds = %8
  %15 = load i32, ptr %3, align 4
  %16 = add i32 %15, 1
  store i32 %16, ptr %3, align 4
  br label %5, !llvm.loop !6

17:                                               ; preds = %5
  call void @post()
  store i32 0, ptr %4, align 4
  br label %18

18:                                               ; preds = %26, %17
  %19 = load i32, ptr %4, align 4
  %20 = icmp ult i32 %19, 4
  br i1 %20, label %21, label %29

21:                                               ; preds = %18
  %22 = load i32, ptr %4, align 4
  %23 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %22
  %24 = load i32, ptr %23, align 4
  %25 = call i32 @pthread_join(i32 noundef %24, ptr noundef null)
  br label %26

26:                                               ; preds = %21
  %27 = load i32, ptr %4, align 4
  %28 = add i32 %27, 1
  store i32 %28, ptr %4, align 4
  br label %18, !llvm.loop !8

29:                                               ; preds = %18
  call void @check()
  call void @fini()
  ret i32 0
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define internal ptr @run(ptr noundef %0) #0 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
  %7 = load ptr, ptr %2, align 4
  %8 = ptrtoint ptr %7 to i32
  store i32 %8, ptr %3, align 4
  store i32 0, ptr %4, align 4
  br label %9

9:                                                ; preds = %64, %1
  %10 = load i32, ptr %4, align 4
  %11 = icmp eq i32 %10, 0
  br i1 %11, label %21, label %12

12:                                               ; preds = %9
  %13 = load i32, ptr %4, align 4
  %14 = icmp eq i32 %13, 1
  br i1 %14, label %15, label %19

15:                                               ; preds = %12
  %16 = load i32, ptr %3, align 4
  %17 = add i32 %16, 1
  %18 = icmp ult i32 %17, 2
  br label %19

19:                                               ; preds = %15, %12
  %20 = phi i1 [ false, %12 ], [ %18, %15 ]
  br label %21

21:                                               ; preds = %19, %9
  %22 = phi i1 [ true, %9 ], [ %20, %19 ]
  br i1 %22, label %23, label %67

23:                                               ; preds = %21
  store i32 0, ptr %5, align 4
  br label %24

24:                                               ; preds = %40, %23
  %25 = load i32, ptr %5, align 4
  %26 = icmp eq i32 %25, 0
  br i1 %26, label %36, label %27

27:                                               ; preds = %24
  %28 = load i32, ptr %5, align 4
  %29 = icmp eq i32 %28, 1
  br i1 %29, label %30, label %34

30:                                               ; preds = %27
  %31 = load i32, ptr %3, align 4
  %32 = add i32 %31, 1
  %33 = icmp ult i32 %32, 1
  br label %34

34:                                               ; preds = %30, %27
  %35 = phi i1 [ false, %27 ], [ %33, %30 ]
  br label %36

36:                                               ; preds = %34, %24
  %37 = phi i1 [ true, %24 ], [ %35, %34 ]
  br i1 %37, label %38, label %43

38:                                               ; preds = %36
  %39 = load i32, ptr %3, align 4
  call void @acquire(i32 noundef %39)
  call void @cs()
  br label %40

40:                                               ; preds = %38
  %41 = load i32, ptr %5, align 4
  %42 = add nsw i32 %41, 1
  store i32 %42, ptr %5, align 4
  br label %24, !llvm.loop !9

43:                                               ; preds = %36
  store i32 0, ptr %6, align 4
  br label %44

44:                                               ; preds = %60, %43
  %45 = load i32, ptr %6, align 4
  %46 = icmp eq i32 %45, 0
  br i1 %46, label %56, label %47

47:                                               ; preds = %44
  %48 = load i32, ptr %6, align 4
  %49 = icmp eq i32 %48, 1
  br i1 %49, label %50, label %54

50:                                               ; preds = %47
  %51 = load i32, ptr %3, align 4
  %52 = add i32 %51, 1
  %53 = icmp ult i32 %52, 1
  br label %54

54:                                               ; preds = %50, %47
  %55 = phi i1 [ false, %47 ], [ %53, %50 ]
  br label %56

56:                                               ; preds = %54, %44
  %57 = phi i1 [ true, %44 ], [ %55, %54 ]
  br i1 %57, label %58, label %63

58:                                               ; preds = %56
  %59 = load i32, ptr %3, align 4
  call void @release(i32 noundef %59)
  br label %60

60:                                               ; preds = %58
  %61 = load i32, ptr %6, align 4
  %62 = add nsw i32 %61, 1
  store i32 %62, ptr %6, align 4
  br label %44, !llvm.loop !10

63:                                               ; preds = %56
  br label %64

64:                                               ; preds = %63
  %65 = load i32, ptr %4, align 4
  %66 = add nsw i32 %65, 1
  store i32 %66, ptr %4, align 4
  br label %9, !llvm.loop !11

67:                                               ; preds = %21
  ret ptr null
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define dso_local void @acquire(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca i8, align 1
  store i32 %0, ptr %2, align 4
  %4 = load i32, ptr %2, align 4
  %5 = icmp eq i32 %4, 3
  br i1 %5, label %6, label %14

6:                                                ; preds = %1
  %7 = load i32, ptr %2, align 4
  %8 = getelementptr inbounds [4 x %struct.hem_node_s], ptr @nodes, i32 0, i32 %7
  %9 = call i32 @hemlock_tryacquire(ptr noundef @lock, ptr noundef %8)
  %10 = icmp ne i32 %9, 0
  %11 = zext i1 %10 to i8
  store i8 %11, ptr %3, align 1
  %12 = load i8, ptr %3, align 1
  %13 = trunc i8 %12 to i1
  call void @verification_assume(i1 noundef zeroext %13)
  br label %17

14:                                               ; preds = %1
  %15 = load i32, ptr %2, align 4
  %16 = getelementptr inbounds [4 x %struct.hem_node_s], ptr @nodes, i32 0, i32 %15
  call void @hemlock_acquire(ptr noundef @lock, ptr noundef %16)
  br label %17

17:                                               ; preds = %14, %6
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal i32 @hemlock_tryacquire(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
  store ptr %1, ptr %4, align 4
  store ptr null, ptr %5, align 4
  %6 = load ptr, ptr %4, align 4
  %7 = getelementptr inbounds %struct.hem_node_s, ptr %6, i32 0, i32 0
  call void @vatomicptr_write_rlx(ptr noundef %7, ptr noundef null)
  %8 = load ptr, ptr %3, align 4
  %9 = getelementptr inbounds %struct.hemlock_s, ptr %8, i32 0, i32 0
  %10 = load ptr, ptr %4, align 4
  %11 = call ptr @vatomicptr_cmpxchg_acq(ptr noundef %9, ptr noundef null, ptr noundef %10)
  store ptr %11, ptr %5, align 4
  %12 = load ptr, ptr %5, align 4
  %13 = icmp eq ptr %12, null
  %14 = zext i1 %13 to i32
  ret i32 %14
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_assume(i1 noundef zeroext %0) #0 {
  %2 = alloca i8, align 1
  %3 = zext i1 %0 to i8
  store i8 %3, ptr %2, align 1
  br label %4

4:                                                ; preds = %1
  br label %5

5:                                                ; preds = %4
  %6 = load i8, ptr %2, align 1
  %7 = trunc i8 %6 to i1
  br label %8

8:                                                ; preds = %5
  br label %9

9:                                                ; preds = %8
  br label %10

10:                                               ; preds = %9
  br label %11

11:                                               ; preds = %10
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @hemlock_acquire(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
  store ptr %1, ptr %4, align 4
  store ptr null, ptr %5, align 4
  %6 = load ptr, ptr %4, align 4
  %7 = getelementptr inbounds %struct.hem_node_s, ptr %6, i32 0, i32 0
  call void @vatomicptr_write_rlx(ptr noundef %7, ptr noundef null)
  %8 = load ptr, ptr %3, align 4
  %9 = getelementptr inbounds %struct.hemlock_s, ptr %8, i32 0, i32 0
  %10 = load ptr, ptr %4, align 4
  %11 = call ptr @vatomicptr_xchg(ptr noundef %9, ptr noundef %10)
  store ptr %11, ptr %5, align 4
  %12 = load ptr, ptr %5, align 4
  %13 = icmp eq ptr %12, null
  br i1 %13, label %14, label %15

14:                                               ; preds = %2
  br label %22

15:                                               ; preds = %2
  %16 = load ptr, ptr %5, align 4
  %17 = getelementptr inbounds %struct.hem_node_s, ptr %16, i32 0, i32 0
  %18 = load ptr, ptr %3, align 4
  %19 = call ptr @vatomicptr_await_eq_acq(ptr noundef %17, ptr noundef %18)
  %20 = load ptr, ptr %5, align 4
  %21 = getelementptr inbounds %struct.hem_node_s, ptr %20, i32 0, i32 0
  call void @vatomicptr_write_rlx(ptr noundef %21, ptr noundef null)
  br label %22

22:                                               ; preds = %15, %14
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local void @release(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
  %3 = load i32, ptr %2, align 4
  %4 = getelementptr inbounds [4 x %struct.hem_node_s], ptr @nodes, i32 0, i32 %3
  call void @hemlock_release(ptr noundef @lock, ptr noundef %4)
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @hemlock_release(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
  store ptr %1, ptr %4, align 4
  %5 = load ptr, ptr %3, align 4
  %6 = getelementptr inbounds %struct.hemlock_s, ptr %5, i32 0, i32 0
  %7 = call ptr @vatomicptr_read_rlx(ptr noundef %6)
  %8 = load ptr, ptr %4, align 4
  %9 = icmp eq ptr %7, %8
  br i1 %9, label %10, label %18

10:                                               ; preds = %2
  %11 = load ptr, ptr %3, align 4
  %12 = getelementptr inbounds %struct.hemlock_s, ptr %11, i32 0, i32 0
  %13 = load ptr, ptr %4, align 4
  %14 = call ptr @vatomicptr_cmpxchg_rel(ptr noundef %12, ptr noundef %13, ptr noundef null)
  %15 = load ptr, ptr %4, align 4
  %16 = icmp eq ptr %14, %15
  br i1 %16, label %17, label %18

17:                                               ; preds = %10
  br label %25

18:                                               ; preds = %10, %2
  %19 = load ptr, ptr %4, align 4
  %20 = getelementptr inbounds %struct.hem_node_s, ptr %19, i32 0, i32 0
  %21 = load ptr, ptr %3, align 4
  call void @vatomicptr_write_rel(ptr noundef %20, ptr noundef %21)
  %22 = load ptr, ptr %4, align 4
  %23 = getelementptr inbounds %struct.hem_node_s, ptr %22, i32 0, i32 0
  %24 = call ptr @vatomicptr_await_eq_rlx(ptr noundef %23, ptr noundef null)
  br label %25

25:                                               ; preds = %18, %17
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomicptr_write_rlx(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
  store ptr %1, ptr %4, align 4
  %5 = load ptr, ptr %4, align 4
  %6 = load ptr, ptr %3, align 4
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0
  call void asm sideeffect " \0Astr $0, $1\0A \0A", "r,*Q,~{memory}"(ptr %5, ptr elementtype(ptr) %7) #5, !srcloc !12
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_cmpxchg_acq(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca ptr, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
  store ptr %1, ptr %5, align 4
  store ptr %2, ptr %6, align 4
  %9 = load ptr, ptr %6, align 4
  %10 = load ptr, ptr %5, align 4
  %11 = load ptr, ptr %4, align 4
  %12 = getelementptr inbounds %struct.vatomicptr_s, ptr %11, i32 0, i32 0
  %13 = call { ptr, i32 } asm sideeffect " \0A1:\0Aldrex $0, $4\0Acmp $0, $3\0Abne 2f\0Astrex $1, $2, $4\0Acmp $1, #0 \0Abne 1b\0A2:\0Admb ish \0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(ptr %9, ptr %10, ptr elementtype(ptr) %12) #5, !srcloc !13
  %14 = extractvalue { ptr, i32 } %13, 0
  %15 = extractvalue { ptr, i32 } %13, 1
  store ptr %14, ptr %7, align 4
  store i32 %15, ptr %8, align 4
  %16 = load ptr, ptr %7, align 4
  ret ptr %16
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_xchg(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
  store ptr %1, ptr %4, align 4
  %7 = load ptr, ptr %4, align 4
  %8 = load ptr, ptr %3, align 4
  %9 = getelementptr inbounds %struct.vatomicptr_s, ptr %8, i32 0, i32 0
  %10 = call { ptr, i32 } asm sideeffect "dmb ish \0A1:\0Aldrex $0, $3\0Astrex $1, $2, $3\0Acmp $1, #0 \0Abne 1b\0Admb ish \0A", "=&r,=&r,r,*Q,~{memory},~{cc}"(ptr %7, ptr elementtype(ptr) %9) #5, !srcloc !14
  %11 = extractvalue { ptr, i32 } %10, 0
  %12 = extractvalue { ptr, i32 } %10, 1
  store ptr %11, ptr %5, align 4
  store i32 %12, ptr %6, align 4
  %13 = load ptr, ptr %5, align 4
  ret ptr %13
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_await_eq_acq(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
  store ptr %1, ptr %4, align 4
  %7 = load ptr, ptr %4, align 4
  store ptr %7, ptr %5, align 4
  store ptr null, ptr %6, align 4
  br label %8

8:                                                ; preds = %13, %2
  %9 = load ptr, ptr %3, align 4
  %10 = call ptr @vatomicptr_read_acq(ptr noundef %9)
  store ptr %10, ptr %6, align 4
  %11 = load ptr, ptr %4, align 4
  %12 = icmp ne ptr %10, %11
  br i1 %12, label %13, label %15

13:                                               ; preds = %8
  call void asm sideeffect "yield", "~{memory}"() #5, !srcloc !15
  %14 = load ptr, ptr %6, align 4
  store ptr %14, ptr %5, align 4
  br label %8, !llvm.loop !16

15:                                               ; preds = %8
  %16 = load ptr, ptr %5, align 4
  ret ptr %16
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_read_acq(ptr noundef %0) #0 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
  %4 = load ptr, ptr %2, align 4
  %5 = getelementptr inbounds %struct.vatomicptr_s, ptr %4, i32 0, i32 0
  %6 = call ptr asm sideeffect "ldr $0, $1 \0Admb ish\0A", "=&r,*Q,~{memory}"(ptr elementtype(ptr) %5) #5, !srcloc !17
  store ptr %6, ptr %3, align 4
  %7 = load ptr, ptr %3, align 4
  ret ptr %7
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_read_rlx(ptr noundef %0) #0 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
  %4 = load ptr, ptr %2, align 4
  %5 = getelementptr inbounds %struct.vatomicptr_s, ptr %4, i32 0, i32 0
  %6 = call ptr asm sideeffect "ldr $0, $1 \0A\0A", "=&r,*Q,~{memory}"(ptr elementtype(ptr) %5) #5, !srcloc !18
  store ptr %6, ptr %3, align 4
  %7 = load ptr, ptr %3, align 4
  ret ptr %7
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_cmpxchg_rel(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca ptr, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
  store ptr %1, ptr %5, align 4
  store ptr %2, ptr %6, align 4
  %9 = load ptr, ptr %6, align 4
  %10 = load ptr, ptr %5, align 4
  %11 = load ptr, ptr %4, align 4
  %12 = getelementptr inbounds %struct.vatomicptr_s, ptr %11, i32 0, i32 0
  %13 = call { ptr, i32 } asm sideeffect "dmb ish \0A1:\0Aldrex $0, $4\0Acmp $0, $3\0Abne 2f\0Astrex $1, $2, $4\0Acmp $1, #0 \0Abne 1b\0A2:\0A \0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(ptr %9, ptr %10, ptr elementtype(ptr) %12) #5, !srcloc !19
  %14 = extractvalue { ptr, i32 } %13, 0
  %15 = extractvalue { ptr, i32 } %13, 1
  store ptr %14, ptr %7, align 4
  store i32 %15, ptr %8, align 4
  %16 = load ptr, ptr %7, align 4
  ret ptr %16
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomicptr_write_rel(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
  store ptr %1, ptr %4, align 4
  %5 = load ptr, ptr %4, align 4
  %6 = load ptr, ptr %3, align 4
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0
  call void asm sideeffect "dmb ish \0Astr $0, $1\0A \0A", "r,*Q,~{memory}"(ptr %5, ptr elementtype(ptr) %7) #5, !srcloc !20
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_await_eq_rlx(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
  store ptr %1, ptr %4, align 4
  %7 = load ptr, ptr %4, align 4
  store ptr %7, ptr %5, align 4
  store ptr null, ptr %6, align 4
  br label %8

8:                                                ; preds = %13, %2
  %9 = load ptr, ptr %3, align 4
  %10 = call ptr @vatomicptr_read_rlx(ptr noundef %9)
  store ptr %10, ptr %6, align 4
  %11 = load ptr, ptr %4, align 4
  %12 = icmp ne ptr %10, %11
  br i1 %12, label %13, label %15

13:                                               ; preds = %8
  call void asm sideeffect "yield", "~{memory}"() #5, !srcloc !21
  %14 = load ptr, ptr %6, align 4
  store ptr %14, ptr %5, align 4
  br label %8, !llvm.loop !22

15:                                               ; preds = %8
  %16 = load ptr, ptr %5, align 4
  ret ptr %16
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 1, !"min_enum_size", i32 4}
!2 = !{i32 8, !"PIC Level", i32 2}
!3 = !{i32 7, !"PIE Level", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 2}
!5 = !{!"Debian clang version 19.1.7 (3+b1)"}
!6 = distinct !{!6, !7}
!7 = !{!"llvm.loop.mustprogress"}
!8 = distinct !{!8, !7}
!9 = distinct !{!9, !7}
!10 = distinct !{!10, !7}
!11 = distinct !{!11, !7}
!12 = !{i64 400292, i64 400307, i64 400334}
!13 = !{i64 414966, i64 414981, i64 414996, i64 415028, i64 415061, i64 415080, i64 415120, i64 415148, i64 415167, i64 415182}
!14 = !{i64 405531, i64 405553, i64 405568, i64 405600, i64 405640, i64 405668, i64 405687}
!15 = !{i64 2148173044}
!16 = distinct !{!16, !7}
!17 = !{i64 396975, i64 397004}
!18 = !{i64 397466, i64 397495}
!19 = !{i64 415745, i64 415767, i64 415782, i64 415814, i64 415847, i64 415866, i64 415906, i64 415934, i64 415953, i64 415968}
!20 = !{i64 399816, i64 399838, i64 399865}
!21 = !{i64 2148173141}
!22 = distinct !{!22, !7}
