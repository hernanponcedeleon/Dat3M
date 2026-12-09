; ModuleID = '/opt/libvsync/test/spinlock/rec_seqlock.c'
source_filename = "/opt/libvsync/test/spinlock/rec_seqlock.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.rec_seqlock_s = type { %struct.seqlock_s, %struct.vatomic32_s, i32, [116 x i8] }
%struct.seqlock_s = type { %struct.vatomic32_s }
%struct.vatomic32_s = type { i32 }

@lock = dso_local global %struct.rec_seqlock_s zeroinitializer, align 128
@g_cs_x = dso_local global i32 0, align 4
@g_cs_y = dso_local global i32 0, align 4
@.str = private unnamed_addr constant [7 x i8] c"a == b\00", align 1
@.str.1 = private unnamed_addr constant [42 x i8] c"/opt/libvsync/test/spinlock/rec_seqlock.c\00", align 1
@__PRETTY_FUNCTION__.reader_cs = private unnamed_addr constant [26 x i8] c"void reader_cs(vuint32_t)\00", align 1
@.str.2 = private unnamed_addr constant [13 x i8] c"(s % 2) == 0\00", align 1
@.str.3 = private unnamed_addr constant [7 x i8] c"x == y\00", align 1
@__PRETTY_FUNCTION__.fini = private unnamed_addr constant [16 x i8] c"void fini(void)\00", align 1
@.str.4 = private unnamed_addr constant [7 x i8] c"x == 3\00", align 1
@.str.5 = private unnamed_addr constant [23 x i8] c"this value is reserved\00", align 1
@.str.6 = private unnamed_addr constant [48 x i8] c"id != (4294967295U) && \22this value is reserved\22\00", align 1
@.str.7 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/include/vsync/spinlock/rec_seqlock.h\00", align 1
@__PRETTY_FUNCTION__.rec_seqlock_acquire = private unnamed_addr constant [53 x i8] c"void rec_seqlock_acquire(rec_seqlock_t *, vuint32_t)\00", align 1
@.str.8 = private unnamed_addr constant [21 x i8] c"(((count)&1U) == 0U)\00", align 1
@.str.9 = private unnamed_addr constant [47 x i8] c"/opt/libvsync/include/vsync/spinlock/seqlock.h\00", align 1
@__PRETTY_FUNCTION__._seqlock_await_even = private unnamed_addr constant [44 x i8] c"seqvalue_t _seqlock_await_even(seqlock_t *)\00", align 1
@.str.10 = private unnamed_addr constant [27 x i8] c"(cur_val & 0x1UL) == 0x1UL\00", align 1
@__PRETTY_FUNCTION__.seqlock_release = private unnamed_addr constant [34 x i8] c"void seqlock_release(seqlock_t *)\00", align 1
@.str.11 = private unnamed_addr constant [18 x i8] c"(((sv)&1U) == 0U)\00", align 1
@__PRETTY_FUNCTION__.seqlock_rend = private unnamed_addr constant [46 x i8] c"vbool_t seqlock_rend(seqlock_t *, seqvalue_t)\00", align 1

; Function Attrs: noinline nounwind optnone
define dso_local void @post() #0 {
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local void @check() #0 {
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local void @writer_acquire(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
  br label %3

3:                                                ; preds = %1
  br label %4

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4
  br label %6

6:                                                ; preds = %4
  br label %7

7:                                                ; preds = %6
  br label %8

8:                                                ; preds = %7
  br label %9

9:                                                ; preds = %8
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local void @writer_release(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
  br label %3

3:                                                ; preds = %1
  br label %4

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4
  br label %6

6:                                                ; preds = %4
  br label %7

7:                                                ; preds = %6
  br label %8

8:                                                ; preds = %7
  br label %9

9:                                                ; preds = %8
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local void @reader_acquire(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
  br label %3

3:                                                ; preds = %1
  br label %4

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4
  br label %6

6:                                                ; preds = %4
  br label %7

7:                                                ; preds = %6
  br label %8

8:                                                ; preds = %7
  br label %9

9:                                                ; preds = %8
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local void @reader_release(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
  br label %3

3:                                                ; preds = %1
  br label %4

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4
  br label %6

6:                                                ; preds = %4
  br label %7

7:                                                ; preds = %6
  br label %8

8:                                                ; preds = %7
  br label %9

9:                                                ; preds = %8
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca [4 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  call void @init()
  store i32 0, ptr %3, align 4
  br label %6

6:                                                ; preds = %15, %0
  %7 = load i32, ptr %3, align 4
  %8 = icmp ult i32 %7, 3
  br i1 %8, label %9, label %18

9:                                                ; preds = %6
  %10 = load i32, ptr %3, align 4
  %11 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %10
  %12 = load i32, ptr %3, align 4
  %13 = inttoptr i32 %12 to ptr
  %14 = call i32 @pthread_create(ptr noundef %11, ptr noundef null, ptr noundef @writer, ptr noundef %13) #4
  br label %15

15:                                               ; preds = %9
  %16 = load i32, ptr %3, align 4
  %17 = add i32 %16, 1
  store i32 %17, ptr %3, align 4
  br label %6, !llvm.loop !6

18:                                               ; preds = %6
  store i32 3, ptr %4, align 4
  br label %19

19:                                               ; preds = %28, %18
  %20 = load i32, ptr %4, align 4
  %21 = icmp ult i32 %20, 4
  br i1 %21, label %22, label %31

22:                                               ; preds = %19
  %23 = load i32, ptr %4, align 4
  %24 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %23
  %25 = load i32, ptr %4, align 4
  %26 = inttoptr i32 %25 to ptr
  %27 = call i32 @pthread_create(ptr noundef %24, ptr noundef null, ptr noundef @reader, ptr noundef %26) #4
  br label %28

28:                                               ; preds = %22
  %29 = load i32, ptr %4, align 4
  %30 = add i32 %29, 1
  store i32 %30, ptr %4, align 4
  br label %19, !llvm.loop !8

31:                                               ; preds = %19
  call void @post()
  store i32 0, ptr %5, align 4
  br label %32

32:                                               ; preds = %40, %31
  %33 = load i32, ptr %5, align 4
  %34 = icmp ult i32 %33, 4
  br i1 %34, label %35, label %43

35:                                               ; preds = %32
  %36 = load i32, ptr %5, align 4
  %37 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %36
  %38 = load i32, ptr %37, align 4
  %39 = call i32 @pthread_join(i32 noundef %38, ptr noundef null)
  br label %40

40:                                               ; preds = %35
  %41 = load i32, ptr %5, align 4
  %42 = add i32 %41, 1
  store i32 %42, ptr %5, align 4
  br label %32, !llvm.loop !9

43:                                               ; preds = %32
  call void @check()
  call void @fini()
  ret i32 0
}

; Function Attrs: noinline nounwind optnone
define dso_local void @init() #0 {
  call void @rec_seqlock_init(ptr noundef @lock)
  ret void
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define internal ptr @writer(ptr noundef %0) #0 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
  %4 = load ptr, ptr %2, align 4
  %5 = ptrtoint ptr %4 to i32
  store i32 %5, ptr %3, align 4
  %6 = load i32, ptr %3, align 4
  call void @writer_acquire(i32 noundef %6)
  %7 = load i32, ptr %3, align 4
  call void @writer_cs(i32 noundef %7)
  %8 = load i32, ptr %3, align 4
  call void @writer_release(i32 noundef %8)
  ret ptr null
}

; Function Attrs: noinline nounwind optnone
define internal ptr @reader(ptr noundef %0) #0 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
  %4 = load ptr, ptr %2, align 4
  %5 = ptrtoint ptr %4 to i32
  store i32 %5, ptr %3, align 4
  %6 = load i32, ptr %3, align 4
  call void @reader_acquire(i32 noundef %6)
  %7 = load i32, ptr %3, align 4
  call void @reader_cs(i32 noundef %7)
  %8 = load i32, ptr %3, align 4
  call void @reader_release(i32 noundef %8)
  ret ptr null
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define dso_local void @fini() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = load i32, ptr @g_cs_x, align 4
  store i32 %3, ptr %1, align 4
  %4 = load i32, ptr @g_cs_y, align 4
  store i32 %4, ptr %2, align 4
  %5 = load i32, ptr %1, align 4
  %6 = load i32, ptr %2, align 4
  %7 = icmp eq i32 %5, %6
  br i1 %7, label %8, label %9

8:                                                ; preds = %0
  br label %10

9:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.1, i32 noundef 78, ptr noundef @__PRETTY_FUNCTION__.fini) #5
  unreachable

10:                                               ; preds = %8
  %11 = load i32, ptr %1, align 4
  %12 = icmp eq i32 %11, 3
  br i1 %12, label %13, label %14

13:                                               ; preds = %10
  br label %15

14:                                               ; preds = %10
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.1, i32 noundef 79, ptr noundef @__PRETTY_FUNCTION__.fini) #5
  unreachable

15:                                               ; preds = %13
  br label %16

16:                                               ; preds = %15
  br label %17

17:                                               ; preds = %16
  %18 = load i32, ptr %1, align 4
  br label %19

19:                                               ; preds = %17
  %20 = load i32, ptr %2, align 4
  br label %21

21:                                               ; preds = %19
  br label %22

22:                                               ; preds = %21
  br label %23

23:                                               ; preds = %22
  br label %24

24:                                               ; preds = %23
  br label %25

25:                                               ; preds = %24
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local void @writer_cs(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
  store i32 0, ptr %3, align 4
  store i32 0, ptr %3, align 4
  br label %4

4:                                                ; preds = %9, %1
  %5 = load i32, ptr %3, align 4
  %6 = icmp ult i32 %5, 2
  br i1 %6, label %7, label %12

7:                                                ; preds = %4
  %8 = load i32, ptr %2, align 4
  call void @rec_seqlock_acquire(ptr noundef @lock, i32 noundef %8)
  br label %9

9:                                                ; preds = %7
  %10 = load i32, ptr %3, align 4
  %11 = add i32 %10, 1
  store i32 %11, ptr %3, align 4
  br label %4, !llvm.loop !10

12:                                               ; preds = %4
  %13 = load i32, ptr @g_cs_x, align 4
  %14 = add i32 %13, 1
  store i32 %14, ptr @g_cs_x, align 4
  %15 = load i32, ptr @g_cs_y, align 4
  %16 = add i32 %15, 1
  store i32 %16, ptr @g_cs_y, align 4
  store i32 0, ptr %3, align 4
  br label %17

17:                                               ; preds = %21, %12
  %18 = load i32, ptr %3, align 4
  %19 = icmp ult i32 %18, 2
  br i1 %19, label %20, label %24

20:                                               ; preds = %17
  call void @rec_seqlock_release(ptr noundef @lock)
  br label %21

21:                                               ; preds = %20
  %22 = load i32, ptr %3, align 4
  %23 = add i32 %22, 1
  store i32 %23, ptr %3, align 4
  br label %17, !llvm.loop !11

24:                                               ; preds = %17
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @rec_seqlock_acquire(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = icmp ne i32 %5, -1
  br i1 %6, label %7, label %9

7:                                                ; preds = %2
  br i1 true, label %8, label %9

8:                                                ; preds = %7
  br label %10

9:                                                ; preds = %7, %2
  call void @__assert_fail(ptr noundef @.str.6, ptr noundef @.str.7, i32 noundef 62, ptr noundef @__PRETTY_FUNCTION__.rec_seqlock_acquire) #5
  unreachable

10:                                               ; preds = %8
  %11 = load ptr, ptr %3, align 4
  %12 = getelementptr inbounds %struct.rec_seqlock_s, ptr %11, i32 0, i32 1
  %13 = call i32 @vatomic32_read_rlx(ptr noundef %12)
  %14 = load i32, ptr %4, align 4
  %15 = icmp eq i32 %13, %14
  br i1 %15, label %16, label %21

16:                                               ; preds = %10
  %17 = load ptr, ptr %3, align 4
  %18 = getelementptr inbounds %struct.rec_seqlock_s, ptr %17, i32 0, i32 2
  %19 = load i32, ptr %18, align 8
  %20 = add i32 %19, 1
  store i32 %20, ptr %18, align 8
  br label %27

21:                                               ; preds = %10
  %22 = load ptr, ptr %3, align 4
  %23 = getelementptr inbounds %struct.rec_seqlock_s, ptr %22, i32 0, i32 0
  call void @seqlock_acquire(ptr noundef %23)
  %24 = load ptr, ptr %3, align 4
  %25 = getelementptr inbounds %struct.rec_seqlock_s, ptr %24, i32 0, i32 1
  %26 = load i32, ptr %4, align 4
  call void @vatomic32_write_rlx(ptr noundef %25, i32 noundef %26)
  br label %27

27:                                               ; preds = %21, %16
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @rec_seqlock_release(ptr noundef %0) #0 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
  %3 = load ptr, ptr %2, align 4
  %4 = getelementptr inbounds %struct.rec_seqlock_s, ptr %3, i32 0, i32 2
  %5 = load i32, ptr %4, align 8
  %6 = icmp eq i32 %5, 0
  br i1 %6, label %7, label %12

7:                                                ; preds = %1
  %8 = load ptr, ptr %2, align 4
  %9 = getelementptr inbounds %struct.rec_seqlock_s, ptr %8, i32 0, i32 1
  call void @vatomic32_write_rlx(ptr noundef %9, i32 noundef -1)
  %10 = load ptr, ptr %2, align 4
  %11 = getelementptr inbounds %struct.rec_seqlock_s, ptr %10, i32 0, i32 0
  call void @seqlock_release(ptr noundef %11)
  br label %17

12:                                               ; preds = %1
  %13 = load ptr, ptr %2, align 4
  %14 = getelementptr inbounds %struct.rec_seqlock_s, ptr %13, i32 0, i32 2
  %15 = load i32, ptr %14, align 8
  %16 = add i32 %15, -1
  store i32 %16, ptr %14, align 8
  br label %17

17:                                               ; preds = %12, %7
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local void @reader_cs(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
  store i32 0, ptr %3, align 4
  store i32 0, ptr %4, align 4
  store i32 0, ptr %5, align 4
  br label %6

6:                                                ; preds = %10, %1
  %7 = call i32 @rec_seqlock_rbegin(ptr noundef @lock)
  store i32 %7, ptr %5, align 4
  %8 = load i32, ptr @g_cs_x, align 4
  store i32 %8, ptr %3, align 4
  %9 = load i32, ptr @g_cs_y, align 4
  store i32 %9, ptr %4, align 4
  br label %10

10:                                               ; preds = %6
  %11 = load i32, ptr %5, align 4
  %12 = call zeroext i1 @rec_seqlock_rend(ptr noundef @lock, i32 noundef %11)
  %13 = xor i1 %12, true
  br i1 %13, label %6, label %14, !llvm.loop !12

14:                                               ; preds = %10
  %15 = load i32, ptr %3, align 4
  %16 = load i32, ptr %4, align 4
  %17 = icmp eq i32 %15, %16
  br i1 %17, label %18, label %19

18:                                               ; preds = %14
  br label %20

19:                                               ; preds = %14
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 62, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #5
  unreachable

20:                                               ; preds = %18
  %21 = load i32, ptr %5, align 4
  %22 = urem i32 %21, 2
  %23 = icmp eq i32 %22, 0
  br i1 %23, label %24, label %25

24:                                               ; preds = %20
  br label %26

25:                                               ; preds = %20
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 63, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #5
  unreachable

26:                                               ; preds = %24
  br label %27

27:                                               ; preds = %26
  br label %28

28:                                               ; preds = %27
  %29 = load i32, ptr %2, align 4
  br label %30

30:                                               ; preds = %28
  %31 = load i32, ptr %3, align 4
  br label %32

32:                                               ; preds = %30
  %33 = load i32, ptr %4, align 4
  br label %34

34:                                               ; preds = %32
  br label %35

35:                                               ; preds = %34
  br label %36

36:                                               ; preds = %35
  br label %37

37:                                               ; preds = %36
  br label %38

38:                                               ; preds = %37
  br label %39

39:                                               ; preds = %38
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal i32 @rec_seqlock_rbegin(ptr noundef %0) #0 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
  %3 = load ptr, ptr %2, align 4
  %4 = getelementptr inbounds %struct.rec_seqlock_s, ptr %3, i32 0, i32 0
  %5 = call i32 @seqlock_rbegin(ptr noundef %4)
  ret i32 %5
}

; Function Attrs: noinline nounwind optnone
define internal zeroext i1 @rec_seqlock_rend(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %5 = load ptr, ptr %3, align 4
  %6 = getelementptr inbounds %struct.rec_seqlock_s, ptr %5, i32 0, i32 0
  %7 = load i32, ptr %4, align 4
  %8 = call zeroext i1 @seqlock_rend(ptr noundef %6, i32 noundef %7)
  ret i1 %8
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define internal void @rec_seqlock_init(ptr noundef %0) #0 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
  %3 = load ptr, ptr %2, align 4
  %4 = getelementptr inbounds %struct.rec_seqlock_s, ptr %3, i32 0, i32 0
  call void @seqlock_init(ptr noundef %4)
  %5 = load ptr, ptr %2, align 4
  %6 = getelementptr inbounds %struct.rec_seqlock_s, ptr %5, i32 0, i32 1
  call void @vatomic32_init(ptr noundef %6, i32 noundef -1)
  %7 = load ptr, ptr %2, align 4
  %8 = getelementptr inbounds %struct.rec_seqlock_s, ptr %7, i32 0, i32 2
  store i32 0, ptr %8, align 8
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
  %4 = load ptr, ptr %2, align 4
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0
  %6 = call i32 asm sideeffect "ldr $0, $1 \0A\0A", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #4, !srcloc !13
  store i32 %6, ptr %3, align 4
  %7 = load i32, ptr %3, align 4
  ret i32 %7
}

; Function Attrs: noinline nounwind optnone
define internal void @seqlock_acquire(ptr noundef %0) #0 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
  store i32 0, ptr %3, align 4
  store i32 0, ptr %4, align 4
  br label %5

5:                                                ; preds = %19, %1
  %6 = load ptr, ptr %2, align 4
  %7 = call i32 @_seqlock_await_even(ptr noundef %6)
  store i32 %7, ptr %3, align 4
  %8 = load ptr, ptr %2, align 4
  %9 = getelementptr inbounds %struct.seqlock_s, ptr %8, i32 0, i32 0
  %10 = load i32, ptr %3, align 4
  %11 = load i32, ptr %3, align 4
  %12 = add i32 %11, 1
  %13 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %9, i32 noundef %10, i32 noundef %12)
  store i32 %13, ptr %4, align 4
  %14 = load i32, ptr %4, align 4
  %15 = load i32, ptr %3, align 4
  %16 = icmp eq i32 %14, %15
  br i1 %16, label %17, label %18

17:                                               ; preds = %5
  br label %20

18:                                               ; preds = %5
  br label %19

19:                                               ; preds = %18
  br i1 true, label %5, label %20

20:                                               ; preds = %19, %17
  call void @vatomic_fence_rel()
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rlx(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = load ptr, ptr %3, align 4
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0
  call void asm sideeffect " \0Astr $0, $1\0A \0A", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #4, !srcloc !14
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal i32 @_seqlock_await_even(ptr noundef %0) #0 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
  %4 = load ptr, ptr %2, align 4
  %5 = getelementptr inbounds %struct.seqlock_s, ptr %4, i32 0, i32 0
  %6 = call i32 @vatomic32_read_acq(ptr noundef %5)
  store i32 %6, ptr %3, align 4
  br label %7

7:                                                ; preds = %11, %1
  %8 = load i32, ptr %3, align 4
  %9 = and i32 %8, 1
  %10 = icmp eq i32 %9, 1
  br i1 %10, label %11, label %16

11:                                               ; preds = %7
  %12 = load ptr, ptr %2, align 4
  %13 = getelementptr inbounds %struct.seqlock_s, ptr %12, i32 0, i32 0
  %14 = load i32, ptr %3, align 4
  %15 = call i32 @vatomic32_await_neq_acq(ptr noundef %13, i32 noundef %14)
  store i32 %15, ptr %3, align 4
  br label %7, !llvm.loop !15

16:                                               ; preds = %7
  %17 = load i32, ptr %3, align 4
  %18 = and i32 %17, 1
  %19 = icmp eq i32 %18, 0
  br i1 %19, label %20, label %21

20:                                               ; preds = %16
  br label %22

21:                                               ; preds = %16
  call void @__assert_fail(ptr noundef @.str.8, ptr noundef @.str.9, i32 noundef 54, ptr noundef @__PRETTY_FUNCTION__._seqlock_await_even) #5
  unreachable

22:                                               ; preds = %20
  %23 = load i32, ptr %3, align 4
  ret i32 %23
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_cmpxchg_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
  store i32 %1, ptr %5, align 4
  store i32 %2, ptr %6, align 4
  %9 = load i32, ptr %6, align 4
  %10 = load i32, ptr %5, align 4
  %11 = load ptr, ptr %4, align 4
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0
  %13 = call { i32, i32 } asm sideeffect " \0A1:\0Aldrex $0, $4\0Acmp $0, $3\0Abne 2f\0Astrex $1, $2, $4\0Acmp $1, #0 \0Abne 1b\0A2:\0Admb ish \0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(i32 %9, i32 %10, ptr elementtype(i32) %12) #4, !srcloc !16
  %14 = extractvalue { i32, i32 } %13, 0
  %15 = extractvalue { i32, i32 } %13, 1
  store i32 %14, ptr %7, align 4
  store i32 %15, ptr %8, align 4
  %16 = load i32, ptr %7, align 4
  ret i32 %16
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic_fence_rel() #0 {
  call void asm sideeffect "dmb ish", "~{memory}"() #4, !srcloc !17
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
  %4 = load ptr, ptr %2, align 4
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0
  %6 = call i32 asm sideeffect "ldr $0, $1 \0Admb ish\0A", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #4, !srcloc !18
  store i32 %6, ptr %3, align 4
  %7 = load i32, ptr %3, align 4
  ret i32 %7
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_neq_acq(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  store i32 0, ptr %5, align 4
  br label %6

6:                                                ; preds = %12, %2
  %7 = load ptr, ptr %3, align 4
  %8 = call i32 @vatomic32_read_acq(ptr noundef %7)
  store i32 %8, ptr %5, align 4
  %9 = load i32, ptr %5, align 4
  %10 = load i32, ptr %4, align 4
  %11 = icmp eq i32 %9, %10
  br i1 %11, label %12, label %13

12:                                               ; preds = %6
  call void asm sideeffect "yield", "~{memory}"() #4, !srcloc !19
  br label %6, !llvm.loop !20

13:                                               ; preds = %6
  %14 = load i32, ptr %5, align 4
  ret i32 %14
}

; Function Attrs: noinline nounwind optnone
define internal void @seqlock_release(ptr noundef %0) #0 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
  %4 = load ptr, ptr %2, align 4
  %5 = getelementptr inbounds %struct.seqlock_s, ptr %4, i32 0, i32 0
  %6 = call i32 @vatomic32_read_rlx(ptr noundef %5)
  store i32 %6, ptr %3, align 4
  %7 = load i32, ptr %3, align 4
  %8 = and i32 %7, 1
  %9 = icmp eq i32 %8, 1
  br i1 %9, label %10, label %11

10:                                               ; preds = %1
  br label %12

11:                                               ; preds = %1
  call void @__assert_fail(ptr noundef @.str.10, ptr noundef @.str.9, i32 noundef 118, ptr noundef @__PRETTY_FUNCTION__.seqlock_release) #5
  unreachable

12:                                               ; preds = %10
  %13 = load ptr, ptr %2, align 4
  %14 = getelementptr inbounds %struct.seqlock_s, ptr %13, i32 0, i32 0
  %15 = load i32, ptr %3, align 4
  %16 = add i32 %15, 1
  call void @vatomic32_write_rel(ptr noundef %14, i32 noundef %16)
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = load ptr, ptr %3, align 4
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0
  call void asm sideeffect "dmb ish \0Astr $0, $1\0A \0A", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #4, !srcloc !21
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal i32 @seqlock_rbegin(ptr noundef %0) #0 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
  %3 = load ptr, ptr %2, align 4
  %4 = call i32 @_seqlock_await_even(ptr noundef %3)
  ret i32 %4
}

; Function Attrs: noinline nounwind optnone
define internal zeroext i1 @seqlock_rend(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = and i32 %5, 1
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %2
  br label %10

9:                                                ; preds = %2
  call void @__assert_fail(ptr noundef @.str.11, ptr noundef @.str.9, i32 noundef 156, ptr noundef @__PRETTY_FUNCTION__.seqlock_rend) #5
  unreachable

10:                                               ; preds = %8
  call void @vatomic_fence_acq()
  %11 = load ptr, ptr %3, align 4
  %12 = getelementptr inbounds %struct.seqlock_s, ptr %11, i32 0, i32 0
  %13 = call i32 @vatomic32_read_rlx(ptr noundef %12)
  %14 = load i32, ptr %4, align 4
  %15 = icmp eq i32 %13, %14
  ret i1 %15
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic_fence_acq() #0 {
  call void asm sideeffect "dmb ish", "~{memory}"() #4, !srcloc !22
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @seqlock_init(ptr noundef %0) #0 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
  %3 = load ptr, ptr %2, align 4
  %4 = getelementptr inbounds %struct.seqlock_s, ptr %3, i32 0, i32 0
  call void @vatomic32_write_rlx(ptr noundef %4, i32 noundef 0)
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_init(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %5 = load ptr, ptr %3, align 4
  %6 = load i32, ptr %4, align 4
  call void @vatomic32_write(ptr noundef %5, i32 noundef %6)
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = load ptr, ptr %3, align 4
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0
  call void asm sideeffect "dmb ish \0Astr $0, $1\0Admb ish \0A", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #4, !srcloc !23
  ret void
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { nounwind }
attributes #5 = { cold noreturn nounwind }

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
!12 = distinct !{!12, !7}
!13 = !{i64 394467, i64 394496}
!14 = !{i64 398796, i64 398811, i64 398838}
!15 = distinct !{!15, !7}
!16 = !{i64 411762, i64 411777, i64 411792, i64 411824, i64 411857, i64 411876, i64 411916, i64 411944, i64 411963, i64 411978}
!17 = !{i64 392416}
!18 = !{i64 393974, i64 394003}
!19 = !{i64 2148171596}
!20 = distinct !{!20, !7}
!21 = !{i64 398321, i64 398343, i64 398370}
!22 = !{i64 392754}
!23 = !{i64 397839, i64 397861, i64 397888}
