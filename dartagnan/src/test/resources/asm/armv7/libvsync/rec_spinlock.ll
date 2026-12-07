; ModuleID = '/opt/libvsync/test/spinlock/rec_spinlock.c'
source_filename = "/opt/libvsync/test/spinlock/rec_spinlock.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.rec_spinlock_s = type { %struct.caslock_s, %struct.vatomic32_s, i32 }
%struct.caslock_s = type { %struct.vatomic32_s }
%struct.vatomic32_s = type { i32 }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !58
@.str = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !17
@.str.1 = private unnamed_addr constant [46 x i8] c"/opt/libvsync/include/test/boilerplate/lock.h\00", align 1, !dbg !24
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !29
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (3 + 0 + 1)\00", align 1, !dbg !33
@lock = dso_local global %struct.rec_spinlock_s { %struct.caslock_s zeroinitializer, %struct.vatomic32_s { i32 -1 }, i32 0 }, align 4, !dbg !38
@.str.3 = private unnamed_addr constant [23 x i8] c"this value is reserved\00", align 1, !dbg !60
@.str.4 = private unnamed_addr constant [48 x i8] c"id != (4294967295U) && \22this value is reserved\22\00", align 1, !dbg !65
@.str.5 = private unnamed_addr constant [52 x i8] c"/opt/libvsync/include/vsync/spinlock/rec_spinlock.h\00", align 1, !dbg !70
@__PRETTY_FUNCTION__.rec_spinlock_tryacquire = private unnamed_addr constant [61 x i8] c"vbool_t rec_spinlock_tryacquire(rec_spinlock_t *, vuint32_t)\00", align 1, !dbg !75
@__PRETTY_FUNCTION__.rec_spinlock_acquire = private unnamed_addr constant [55 x i8] c"void rec_spinlock_acquire(rec_spinlock_t *, vuint32_t)\00", align 1, !dbg !80

; Function Attrs: noinline nounwind optnone
define dso_local void @init() #0 !dbg !93 {
  ret void, !dbg !96
}

; Function Attrs: noinline nounwind optnone
define dso_local void @post() #0 !dbg !97 {
  ret void, !dbg !98
}

; Function Attrs: noinline nounwind optnone
define dso_local void @fini() #0 !dbg !99 {
  ret void, !dbg !100
}

; Function Attrs: noinline nounwind optnone
define dso_local void @cs() #0 !dbg !101 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !102
  %2 = add i32 %1, 1, !dbg !102
  store i32 %2, ptr @g_cs_x, align 4, !dbg !102
  %3 = load i32, ptr @g_cs_y, align 4, !dbg !103
  %4 = add i32 %3, 1, !dbg !103
  store i32 %4, ptr @g_cs_y, align 4, !dbg !103
  ret void, !dbg !104
}

; Function Attrs: noinline nounwind optnone
define dso_local void @check() #0 !dbg !105 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !106
  %2 = load i32, ptr @g_cs_y, align 4, !dbg !106
  %3 = icmp eq i32 %1, %2, !dbg !106
  br i1 %3, label %4, label %5, !dbg !109

4:                                                ; preds = %0
  br label %6, !dbg !109

5:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 100, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !106
  unreachable, !dbg !106

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !110
  %8 = icmp eq i32 %7, 4, !dbg !110
  br i1 %8, label %9, label %10, !dbg !113

9:                                                ; preds = %6
  br label %11, !dbg !113

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 101, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !110
  unreachable, !dbg !110

11:                                               ; preds = %9
  ret void, !dbg !114
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !115 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !120, !DIExpression(), !127)
  call void @init(), !dbg !128
  call void @verification_loop_bound(i32 noundef 4), !dbg !129
    #dbg_declare(ptr %3, !130, !DIExpression(), !132)
  store i32 0, ptr %3, align 4, !dbg !132
  br label %5, !dbg !133

5:                                                ; preds = %14, %0
  %6 = load i32, ptr %3, align 4, !dbg !134
  %7 = icmp ult i32 %6, 3, !dbg !136
  br i1 %7, label %8, label %17, !dbg !137

8:                                                ; preds = %5
  %9 = load i32, ptr %3, align 4, !dbg !138
  %10 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %9, !dbg !140
  %11 = load i32, ptr %3, align 4, !dbg !141
  %12 = inttoptr i32 %11 to ptr, !dbg !142
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #5, !dbg !143
  br label %14, !dbg !144

14:                                               ; preds = %8
  %15 = load i32, ptr %3, align 4, !dbg !145
  %16 = add i32 %15, 1, !dbg !145
  store i32 %16, ptr %3, align 4, !dbg !145
  br label %5, !dbg !146, !llvm.loop !147

17:                                               ; preds = %5
  call void @post(), !dbg !150
  call void @verification_loop_bound(i32 noundef 4), !dbg !151
    #dbg_declare(ptr %4, !152, !DIExpression(), !154)
  store i32 0, ptr %4, align 4, !dbg !154
  br label %18, !dbg !155

18:                                               ; preds = %26, %17
  %19 = load i32, ptr %4, align 4, !dbg !156
  %20 = icmp ult i32 %19, 3, !dbg !158
  br i1 %20, label %21, label %29, !dbg !159

21:                                               ; preds = %18
  %22 = load i32, ptr %4, align 4, !dbg !160
  %23 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %22, !dbg !162
  %24 = load i32, ptr %23, align 4, !dbg !162
  %25 = call i32 @pthread_join(i32 noundef %24, ptr noundef null), !dbg !163
  br label %26, !dbg !164

26:                                               ; preds = %21
  %27 = load i32, ptr %4, align 4, !dbg !165
  %28 = add i32 %27, 1, !dbg !165
  store i32 %28, ptr %4, align 4, !dbg !165
  br label %18, !dbg !166, !llvm.loop !167

29:                                               ; preds = %18
  call void @check(), !dbg !169
  call void @fini(), !dbg !170
  ret i32 0, !dbg !171
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_loop_bound(i32 noundef %0) #0 !dbg !172 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !176, !DIExpression(), !177)
  %3 = load i32, ptr %2, align 4, !dbg !178
  call void @__VERIFIER_loop_bound(i32 noundef %3), !dbg !179
  ret void, !dbg !180
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define internal ptr @run(ptr noundef %0) #0 !dbg !181 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !184, !DIExpression(), !185)
    #dbg_declare(ptr %3, !186, !DIExpression(), !187)
  %7 = load ptr, ptr %2, align 4, !dbg !188
  %8 = ptrtoint ptr %7 to i32, !dbg !189
  store i32 %8, ptr %3, align 4, !dbg !187
  call void @verification_loop_bound(i32 noundef 2), !dbg !190
    #dbg_declare(ptr %4, !191, !DIExpression(), !193)
  store i32 0, ptr %4, align 4, !dbg !193
  br label %9, !dbg !194

9:                                                ; preds = %64, %1
  %10 = load i32, ptr %4, align 4, !dbg !195
  %11 = icmp eq i32 %10, 0, !dbg !197
  br i1 %11, label %21, label %12, !dbg !198

12:                                               ; preds = %9
  %13 = load i32, ptr %4, align 4, !dbg !199
  %14 = icmp eq i32 %13, 1, !dbg !199
  br i1 %14, label %15, label %19, !dbg !199

15:                                               ; preds = %12
  %16 = load i32, ptr %3, align 4, !dbg !199
  %17 = add i32 %16, 1, !dbg !199
  %18 = icmp ult i32 %17, 1, !dbg !199
  br label %19

19:                                               ; preds = %15, %12
  %20 = phi i1 [ false, %12 ], [ %18, %15 ], !dbg !200
  br label %21, !dbg !198

21:                                               ; preds = %19, %9
  %22 = phi i1 [ true, %9 ], [ %20, %19 ]
  br i1 %22, label %23, label %67, !dbg !201

23:                                               ; preds = %21
  call void @verification_loop_bound(i32 noundef 3), !dbg !202
    #dbg_declare(ptr %5, !204, !DIExpression(), !206)
  store i32 0, ptr %5, align 4, !dbg !206
  br label %24, !dbg !207

24:                                               ; preds = %40, %23
  %25 = load i32, ptr %5, align 4, !dbg !208
  %26 = icmp eq i32 %25, 0, !dbg !210
  br i1 %26, label %36, label %27, !dbg !211

27:                                               ; preds = %24
  %28 = load i32, ptr %5, align 4, !dbg !212
  %29 = icmp eq i32 %28, 1, !dbg !212
  br i1 %29, label %30, label %34, !dbg !212

30:                                               ; preds = %27
  %31 = load i32, ptr %3, align 4, !dbg !212
  %32 = add i32 %31, 1, !dbg !212
  %33 = icmp ult i32 %32, 2, !dbg !212
  br label %34

34:                                               ; preds = %30, %27
  %35 = phi i1 [ false, %27 ], [ %33, %30 ], !dbg !213
  br label %36, !dbg !211

36:                                               ; preds = %34, %24
  %37 = phi i1 [ true, %24 ], [ %35, %34 ]
  br i1 %37, label %38, label %43, !dbg !214

38:                                               ; preds = %36
  %39 = load i32, ptr %3, align 4, !dbg !215
  call void @acquire(i32 noundef %39), !dbg !217
  call void @cs(), !dbg !218
  br label %40, !dbg !219

40:                                               ; preds = %38
  %41 = load i32, ptr %5, align 4, !dbg !220
  %42 = add nsw i32 %41, 1, !dbg !220
  store i32 %42, ptr %5, align 4, !dbg !220
  br label %24, !dbg !221, !llvm.loop !222

43:                                               ; preds = %36
  call void @verification_loop_bound(i32 noundef 3), !dbg !224
    #dbg_declare(ptr %6, !225, !DIExpression(), !227)
  store i32 0, ptr %6, align 4, !dbg !227
  br label %44, !dbg !228

44:                                               ; preds = %60, %43
  %45 = load i32, ptr %6, align 4, !dbg !229
  %46 = icmp eq i32 %45, 0, !dbg !231
  br i1 %46, label %56, label %47, !dbg !232

47:                                               ; preds = %44
  %48 = load i32, ptr %6, align 4, !dbg !233
  %49 = icmp eq i32 %48, 1, !dbg !233
  br i1 %49, label %50, label %54, !dbg !233

50:                                               ; preds = %47
  %51 = load i32, ptr %3, align 4, !dbg !233
  %52 = add i32 %51, 1, !dbg !233
  %53 = icmp ult i32 %52, 2, !dbg !233
  br label %54

54:                                               ; preds = %50, %47
  %55 = phi i1 [ false, %47 ], [ %53, %50 ], !dbg !234
  br label %56, !dbg !232

56:                                               ; preds = %54, %44
  %57 = phi i1 [ true, %44 ], [ %55, %54 ]
  br i1 %57, label %58, label %63, !dbg !235

58:                                               ; preds = %56
  %59 = load i32, ptr %3, align 4, !dbg !236
  call void @release(i32 noundef %59), !dbg !238
  br label %60, !dbg !239

60:                                               ; preds = %58
  %61 = load i32, ptr %6, align 4, !dbg !240
  %62 = add nsw i32 %61, 1, !dbg !240
  store i32 %62, ptr %6, align 4, !dbg !240
  br label %44, !dbg !241, !llvm.loop !242

63:                                               ; preds = %56
  br label %64, !dbg !244

64:                                               ; preds = %63
  %65 = load i32, ptr %4, align 4, !dbg !245
  %66 = add nsw i32 %65, 1, !dbg !245
  store i32 %66, ptr %4, align 4, !dbg !245
  br label %9, !dbg !246, !llvm.loop !247

67:                                               ; preds = %21
  ret ptr null, !dbg !249
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define dso_local void @acquire(i32 noundef %0) #0 !dbg !250 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !251, !DIExpression(), !252)
  %3 = load i32, ptr %2, align 4, !dbg !253
  %4 = icmp eq i32 %3, 2, !dbg !255
  br i1 %4, label %5, label %17, !dbg !256

5:                                                ; preds = %1
  call void @verification_loop_begin(), !dbg !257
  br label %6, !dbg !257

6:                                                ; preds = %15, %5
  call void @verification_spin_start(), !dbg !260
  %7 = load i32, ptr %2, align 4, !dbg !260
  %8 = call zeroext i1 @rec_spinlock_tryacquire(ptr noundef @lock, i32 noundef %7), !dbg !260
  br i1 %8, label %10, label %9, !dbg !260

9:                                                ; preds = %6
  br label %11, !dbg !260

10:                                               ; preds = %6
  call void @verification_spin_end(i32 noundef 1), !dbg !260
  br label %11, !dbg !260

11:                                               ; preds = %10, %9
  %12 = phi i32 [ 1, %9 ], [ 0, %10 ], !dbg !260
  %13 = icmp ne i32 %12, 0, !dbg !257
  br i1 %13, label %14, label %16, !dbg !257

14:                                               ; preds = %11
  br label %15, !dbg !262

15:                                               ; preds = %14
  call void @verification_spin_end(i32 noundef 0), !dbg !260
  br label %6, !dbg !260, !llvm.loop !264

16:                                               ; preds = %11
  br label %19, !dbg !266

17:                                               ; preds = %1
  %18 = load i32, ptr %2, align 4, !dbg !267
  call void @rec_spinlock_acquire(ptr noundef @lock, i32 noundef %18), !dbg !269
  br label %19

19:                                               ; preds = %17, %16
  ret void, !dbg !270
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_loop_begin() #0 !dbg !271 {
  ret void, !dbg !272
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_start() #0 !dbg !273 {
  ret void, !dbg !274
}

; Function Attrs: noinline nounwind optnone
define internal zeroext i1 @rec_spinlock_tryacquire(ptr noundef %0, i32 noundef %1) #0 !dbg !275 {
  %3 = alloca i1, align 1
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !281, !DIExpression(), !282)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !283, !DIExpression(), !282)
    #dbg_declare(ptr %6, !284, !DIExpression(), !282)
  %7 = load ptr, ptr %4, align 4, !dbg !282
  %8 = getelementptr inbounds %struct.rec_spinlock_s, ptr %7, i32 0, i32 1, !dbg !282
  %9 = call i32 @vatomic32_read_rlx(ptr noundef %8), !dbg !282
  store i32 %9, ptr %6, align 4, !dbg !282
  %10 = load i32, ptr %5, align 4, !dbg !285
  %11 = icmp ne i32 %10, -1, !dbg !285
  br i1 %11, label %12, label %14, !dbg !285

12:                                               ; preds = %2
  br i1 true, label %13, label %14, !dbg !288

13:                                               ; preds = %12
  br label %15, !dbg !288

14:                                               ; preds = %12, %2
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.5, i32 noundef 28, ptr noundef @__PRETTY_FUNCTION__.rec_spinlock_tryacquire) #4, !dbg !285
  unreachable, !dbg !285

15:                                               ; preds = %13
  %16 = load i32, ptr %6, align 4, !dbg !289
  %17 = load i32, ptr %5, align 4, !dbg !289
  %18 = icmp eq i32 %16, %17, !dbg !289
  br i1 %18, label %19, label %24, !dbg !282

19:                                               ; preds = %15
  %20 = load ptr, ptr %4, align 4, !dbg !291
  %21 = getelementptr inbounds %struct.rec_spinlock_s, ptr %20, i32 0, i32 2, !dbg !291
  %22 = load i32, ptr %21, align 4, !dbg !291
  %23 = add i32 %22, 1, !dbg !291
  store i32 %23, ptr %21, align 4, !dbg !291
  store i1 true, ptr %3, align 1, !dbg !291
  br label %37, !dbg !291

24:                                               ; preds = %15
  %25 = load i32, ptr %6, align 4, !dbg !293
  %26 = icmp ne i32 %25, -1, !dbg !293
  br i1 %26, label %27, label %28, !dbg !282

27:                                               ; preds = %24
  store i1 false, ptr %3, align 1, !dbg !295
  br label %37, !dbg !295

28:                                               ; preds = %24
  %29 = load ptr, ptr %4, align 4, !dbg !297
  %30 = getelementptr inbounds %struct.rec_spinlock_s, ptr %29, i32 0, i32 0, !dbg !297
  %31 = call zeroext i1 @caslock_tryacquire(ptr noundef %30), !dbg !297
  br i1 %31, label %33, label %32, !dbg !282

32:                                               ; preds = %28
  store i1 false, ptr %3, align 1, !dbg !299
  br label %37, !dbg !299

33:                                               ; preds = %28
  %34 = load ptr, ptr %4, align 4, !dbg !282
  %35 = getelementptr inbounds %struct.rec_spinlock_s, ptr %34, i32 0, i32 1, !dbg !282
  %36 = load i32, ptr %5, align 4, !dbg !282
  call void @vatomic32_write_rlx(ptr noundef %35, i32 noundef %36), !dbg !282
  store i1 true, ptr %3, align 1, !dbg !282
  br label %37, !dbg !282

37:                                               ; preds = %33, %32, %27, %19
  %38 = load i1, ptr %3, align 1, !dbg !282
  ret i1 %38, !dbg !282
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_end(i32 noundef %0) #0 !dbg !301 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !304, !DIExpression(), !305)
  ret void, !dbg !306
}

; Function Attrs: noinline nounwind optnone
define internal void @rec_spinlock_acquire(ptr noundef %0, i32 noundef %1) #0 !dbg !307 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !310, !DIExpression(), !311)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !312, !DIExpression(), !311)
  %5 = load i32, ptr %4, align 4, !dbg !313
  %6 = icmp ne i32 %5, -1, !dbg !313
  br i1 %6, label %7, label %9, !dbg !313

7:                                                ; preds = %2
  br i1 true, label %8, label %9, !dbg !316

8:                                                ; preds = %7
  br label %10, !dbg !316

9:                                                ; preds = %7, %2
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.5, i32 noundef 28, ptr noundef @__PRETTY_FUNCTION__.rec_spinlock_acquire) #4, !dbg !313
  unreachable, !dbg !313

10:                                               ; preds = %8
  %11 = load ptr, ptr %3, align 4, !dbg !317
  %12 = getelementptr inbounds %struct.rec_spinlock_s, ptr %11, i32 0, i32 1, !dbg !317
  %13 = call i32 @vatomic32_read_rlx(ptr noundef %12), !dbg !317
  %14 = load i32, ptr %4, align 4, !dbg !317
  %15 = icmp eq i32 %13, %14, !dbg !317
  br i1 %15, label %16, label %21, !dbg !311

16:                                               ; preds = %10
  %17 = load ptr, ptr %3, align 4, !dbg !319
  %18 = getelementptr inbounds %struct.rec_spinlock_s, ptr %17, i32 0, i32 2, !dbg !319
  %19 = load i32, ptr %18, align 4, !dbg !319
  %20 = add i32 %19, 1, !dbg !319
  store i32 %20, ptr %18, align 4, !dbg !319
  br label %27, !dbg !319

21:                                               ; preds = %10
  %22 = load ptr, ptr %3, align 4, !dbg !311
  %23 = getelementptr inbounds %struct.rec_spinlock_s, ptr %22, i32 0, i32 0, !dbg !311
  call void @caslock_acquire(ptr noundef %23), !dbg !311
  %24 = load ptr, ptr %3, align 4, !dbg !311
  %25 = getelementptr inbounds %struct.rec_spinlock_s, ptr %24, i32 0, i32 1, !dbg !311
  %26 = load i32, ptr %4, align 4, !dbg !311
  call void @vatomic32_write_rlx(ptr noundef %25, i32 noundef %26), !dbg !311
  br label %27, !dbg !311

27:                                               ; preds = %21, %16
  ret void, !dbg !311
}

; Function Attrs: noinline nounwind optnone
define dso_local void @release(i32 noundef %0) #0 !dbg !321 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !322, !DIExpression(), !323)
  br label %3, !dbg !324

3:                                                ; preds = %1
  br label %4, !dbg !325

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !327
  br label %6, !dbg !327

6:                                                ; preds = %4
  br label %7, !dbg !329

7:                                                ; preds = %6
  br label %8, !dbg !327

8:                                                ; preds = %7
  br label %9, !dbg !325

9:                                                ; preds = %8
  call void @rec_spinlock_release(ptr noundef @lock), !dbg !331
  ret void, !dbg !332
}

; Function Attrs: noinline nounwind optnone
define internal void @rec_spinlock_release(ptr noundef %0) #0 !dbg !333 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !336, !DIExpression(), !337)
  %3 = load ptr, ptr %2, align 4, !dbg !338
  %4 = getelementptr inbounds %struct.rec_spinlock_s, ptr %3, i32 0, i32 2, !dbg !338
  %5 = load i32, ptr %4, align 4, !dbg !338
  %6 = icmp eq i32 %5, 0, !dbg !338
  br i1 %6, label %7, label %12, !dbg !337

7:                                                ; preds = %1
  %8 = load ptr, ptr %2, align 4, !dbg !340
  %9 = getelementptr inbounds %struct.rec_spinlock_s, ptr %8, i32 0, i32 1, !dbg !340
  call void @vatomic32_write_rlx(ptr noundef %9, i32 noundef -1), !dbg !340
  %10 = load ptr, ptr %2, align 4, !dbg !340
  %11 = getelementptr inbounds %struct.rec_spinlock_s, ptr %10, i32 0, i32 0, !dbg !340
  call void @caslock_release(ptr noundef %11), !dbg !340
  br label %17, !dbg !340

12:                                               ; preds = %1
  %13 = load ptr, ptr %2, align 4, !dbg !342
  %14 = getelementptr inbounds %struct.rec_spinlock_s, ptr %13, i32 0, i32 2, !dbg !342
  %15 = load i32, ptr %14, align 4, !dbg !342
  %16 = add i32 %15, -1, !dbg !342
  store i32 %16, ptr %14, align 4, !dbg !342
  br label %17

17:                                               ; preds = %12, %7
  ret void, !dbg !337
}

declare void @__VERIFIER_loop_bound(i32 noundef) #3

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !344 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !349, !DIExpression(), !350)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !351, !srcloc !352
    #dbg_declare(ptr %3, !353, !DIExpression(), !354)
  %5 = load ptr, ptr %2, align 4, !dbg !355
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !356
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !357
  store i32 %7, ptr %4, align 4, !dbg !357
  %8 = load i32, ptr %4, align 4, !dbg !357
  store i32 %8, ptr %3, align 4, !dbg !354
  call void asm sideeffect "", "~{memory}"() #5, !dbg !358, !srcloc !359
  %9 = load i32, ptr %3, align 4, !dbg !360
  ret i32 %9, !dbg !361
}

; Function Attrs: noinline nounwind optnone
define internal zeroext i1 @caslock_tryacquire(ptr noundef %0) #0 !dbg !362 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !366, !DIExpression(), !367)
  %3 = load ptr, ptr %2, align 4, !dbg !368
  %4 = getelementptr inbounds %struct.caslock_s, ptr %3, i32 0, i32 0, !dbg !369
  %5 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %4, i32 noundef 0, i32 noundef 1), !dbg !370
  %6 = icmp eq i32 %5, 0, !dbg !371
  ret i1 %6, !dbg !372
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !373 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !376, !DIExpression(), !377)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !378, !DIExpression(), !379)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !380, !srcloc !381
  %6 = load ptr, ptr %3, align 4, !dbg !382
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !383
  %8 = load i32, ptr %4, align 4, !dbg !384
  store i32 %8, ptr %5, align 4, !dbg !385
  %9 = load i32, ptr %5, align 4, !dbg !385
  store atomic i32 %9, ptr %7 monotonic, align 4, !dbg !385
  call void asm sideeffect "", "~{memory}"() #5, !dbg !386, !srcloc !387
  ret void, !dbg !388
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_cmpxchg_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !389 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !392, !DIExpression(), !393)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !394, !DIExpression(), !395)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !396, !DIExpression(), !397)
    #dbg_declare(ptr %7, !398, !DIExpression(), !399)
  %10 = load i32, ptr %5, align 4, !dbg !400
  store i32 %10, ptr %7, align 4, !dbg !399
  call void asm sideeffect "", "~{memory}"() #5, !dbg !401, !srcloc !402
  %11 = load ptr, ptr %4, align 4, !dbg !403
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !404
  %13 = load i32, ptr %6, align 4, !dbg !405
  store i32 %13, ptr %8, align 4, !dbg !406
  %14 = load i32, ptr %7, align 4, !dbg !406
  %15 = load i32, ptr %8, align 4, !dbg !406
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 acquire acquire, align 4, !dbg !406
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !406
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !406
  br i1 %18, label %20, label %19, !dbg !406

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !406
  br label %20, !dbg !406

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !406
  store i8 %21, ptr %9, align 1, !dbg !406
  %22 = load i8, ptr %9, align 1, !dbg !406
  %23 = trunc i8 %22 to i1, !dbg !406
  call void asm sideeffect "", "~{memory}"() #5, !dbg !407, !srcloc !408
  %24 = load i32, ptr %7, align 4, !dbg !409
  ret i32 %24, !dbg !410
}

; Function Attrs: noinline nounwind optnone
define internal void @caslock_acquire(ptr noundef %0) #0 !dbg !411 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !414, !DIExpression(), !415)
  %3 = load ptr, ptr %2, align 4, !dbg !416
  %4 = getelementptr inbounds %struct.caslock_s, ptr %3, i32 0, i32 0, !dbg !417
  %5 = call i32 @vatomic32_await_eq_set_acq(ptr noundef %4, i32 noundef 0, i32 noundef 1), !dbg !418
  ret void, !dbg !419
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_eq_set_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !420 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !422, !DIExpression(), !423)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !424, !DIExpression(), !425)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !426, !DIExpression(), !427)
  br label %7, !dbg !428

7:                                                ; preds = %11, %3
  %8 = load ptr, ptr %4, align 4, !dbg !429
  %9 = load i32, ptr %5, align 4, !dbg !431
  %10 = call i32 @vatomic32_await_eq_rlx(ptr noundef %8, i32 noundef %9), !dbg !432
  br label %11, !dbg !433

11:                                               ; preds = %7
  %12 = load ptr, ptr %4, align 4, !dbg !434
  %13 = load i32, ptr %5, align 4, !dbg !435
  %14 = load i32, ptr %6, align 4, !dbg !436
  %15 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %12, i32 noundef %13, i32 noundef %14), !dbg !437
  %16 = load i32, ptr %5, align 4, !dbg !438
  %17 = icmp ne i32 %15, %16, !dbg !439
  br i1 %17, label %7, label %18, !dbg !433, !llvm.loop !440

18:                                               ; preds = %11
  %19 = load i32, ptr %5, align 4, !dbg !442
  ret i32 %19, !dbg !443
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_eq_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !444 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !447, !DIExpression(), !448)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !449, !DIExpression(), !450)
    #dbg_declare(ptr %5, !451, !DIExpression(), !452)
  %7 = load i32, ptr %4, align 4, !dbg !453
  store i32 %7, ptr %5, align 4, !dbg !452
    #dbg_declare(ptr %6, !454, !DIExpression(), !455)
  store i32 0, ptr %6, align 4, !dbg !455
  call void @verification_loop_begin(), !dbg !456
  br label %8, !dbg !456

8:                                                ; preds = %22, %2
  call void @verification_spin_start(), !dbg !458
  %9 = load ptr, ptr %3, align 4, !dbg !458
  %10 = call i32 @vatomic32_read_rlx(ptr noundef %9), !dbg !458
  store i32 %10, ptr %6, align 4, !dbg !458
  %11 = load i32, ptr %4, align 4, !dbg !458
  %12 = icmp ne i32 %10, %11, !dbg !458
  br i1 %12, label %13, label %14, !dbg !458

13:                                               ; preds = %8
  br label %15, !dbg !458

14:                                               ; preds = %8
  call void @verification_spin_end(i32 noundef 1), !dbg !458
  br label %15, !dbg !458

15:                                               ; preds = %14, %13
  %16 = phi i32 [ 1, %13 ], [ 0, %14 ], !dbg !458
  %17 = icmp ne i32 %16, 0, !dbg !456
  br i1 %17, label %18, label %23, !dbg !456

18:                                               ; preds = %15
  br label %19, !dbg !460

19:                                               ; preds = %18
  br label %20, !dbg !462

20:                                               ; preds = %19
  %21 = load i32, ptr %6, align 4, !dbg !464
  store i32 %21, ptr %5, align 4, !dbg !465
  br label %22, !dbg !466

22:                                               ; preds = %20
  call void @verification_spin_end(i32 noundef 0), !dbg !458
  br label %8, !dbg !458, !llvm.loop !467

23:                                               ; preds = %15
  %24 = load i32, ptr %5, align 4, !dbg !469
  ret i32 %24, !dbg !470
}

; Function Attrs: noinline nounwind optnone
define internal void @caslock_release(ptr noundef %0) #0 !dbg !471 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !472, !DIExpression(), !473)
  %3 = load ptr, ptr %2, align 4, !dbg !474
  %4 = getelementptr inbounds %struct.caslock_s, ptr %3, i32 0, i32 0, !dbg !475
  call void @vatomic32_write_rel(ptr noundef %4, i32 noundef 0), !dbg !476
  ret void, !dbg !477
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !478 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !479, !DIExpression(), !480)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !481, !DIExpression(), !482)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !483, !srcloc !484
  %6 = load ptr, ptr %3, align 4, !dbg !485
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !486
  %8 = load i32, ptr %4, align 4, !dbg !487
  store i32 %8, ptr %5, align 4, !dbg !488
  %9 = load i32, ptr %5, align 4, !dbg !488
  store atomic i32 %9, ptr %7 release, align 4, !dbg !488
  call void asm sideeffect "", "~{memory}"() #5, !dbg !489, !srcloc !490
  ret void, !dbg !491
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!85, !86, !87, !88, !89, !90, !91}
!llvm.ident = !{!92}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !19, line: 88, type: !11, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !16, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/rec_spinlock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "7a4e9fb56e768cf59acc7db951e92481")
!4 = !{!5, !6, !11}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 37, baseType: !8)
!7 = !DIFile(filename: "libvsync/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "aaa1f2b109e421984c5d277d9f20f032")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !9, line: 85, baseType: !10)
!9 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!10 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 35, baseType: !12)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !13, line: 26, baseType: !14)
!13 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !15, line: 42, baseType: !10)
!15 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!16 = !{!17, !24, !29, !33, !38, !0, !58, !60, !65, !70, !75, !80}
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !19, line: 100, type: !20, isLocal: true, isDefinition: true)
!19 = !DIFile(filename: "libvsync/include/test/boilerplate/lock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "d689a6987f72148dad99548d545cde0a")
!20 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 136, elements: !22)
!21 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!22 = !{!23}
!23 = !DISubrange(count: 17)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !19, line: 100, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 368, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 46)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !19, line: 100, type: !31, isLocal: true, isDefinition: true)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 136, elements: !22)
!32 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !21)
!33 = !DIGlobalVariableExpression(var: !34, expr: !DIExpression())
!34 = distinct !DIGlobalVariable(scope: null, file: !19, line: 101, type: !35, isLocal: true, isDefinition: true)
!35 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 176, elements: !36)
!36 = !{!37}
!37 = !DISubrange(count: 22)
!38 = !DIGlobalVariableExpression(var: !39, expr: !DIExpression())
!39 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !40, line: 11, type: !41, isLocal: false, isDefinition: true)
!40 = !DIFile(filename: "libvsync/test/spinlock/rec_spinlock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "7a4e9fb56e768cf59acc7db951e92481")
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "rec_spinlock_t", file: !42, line: 26, baseType: !43)
!42 = !DIFile(filename: "libvsync/include/vsync/spinlock/rec_spinlock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "c02fbc8b01cca13b51acd41a504ba5d8")
!43 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rec_spinlock_s", file: !42, line: 26, size: 96, elements: !44)
!44 = !{!45, !56, !57}
!45 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !43, file: !42, line: 26, baseType: !46, size: 32)
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "caslock_t", file: !47, line: 22, baseType: !48)
!47 = !DIFile(filename: "libvsync/include/vsync/spinlock/caslock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "9bdc916cb4c7f37ddf64021d12109a8a")
!48 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "caslock_s", file: !47, line: 20, size: 32, elements: !49)
!49 = !{!50}
!50 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !48, file: !47, line: 21, baseType: !51, size: 32, align: 32)
!51 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !52, line: 35, baseType: !53)
!52 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!53 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !52, line: 33, size: 32, align: 32, elements: !54)
!54 = !{!55}
!55 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !53, file: !52, line: 34, baseType: !11, size: 32)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !43, file: !42, line: 26, baseType: !51, size: 32, align: 32, offset: 32)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !43, file: !42, line: 26, baseType: !11, size: 32, offset: 64)
!58 = !DIGlobalVariableExpression(var: !59, expr: !DIExpression())
!59 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !19, line: 89, type: !11, isLocal: true, isDefinition: true)
!60 = !DIGlobalVariableExpression(var: !61, expr: !DIExpression())
!61 = distinct !DIGlobalVariable(scope: null, file: !42, line: 26, type: !62, isLocal: true, isDefinition: true)
!62 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 184, elements: !63)
!63 = !{!64}
!64 = !DISubrange(count: 23)
!65 = !DIGlobalVariableExpression(var: !66, expr: !DIExpression())
!66 = distinct !DIGlobalVariable(scope: null, file: !42, line: 26, type: !67, isLocal: true, isDefinition: true)
!67 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 384, elements: !68)
!68 = !{!69}
!69 = !DISubrange(count: 48)
!70 = !DIGlobalVariableExpression(var: !71, expr: !DIExpression())
!71 = distinct !DIGlobalVariable(scope: null, file: !42, line: 26, type: !72, isLocal: true, isDefinition: true)
!72 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 416, elements: !73)
!73 = !{!74}
!74 = !DISubrange(count: 52)
!75 = !DIGlobalVariableExpression(var: !76, expr: !DIExpression())
!76 = distinct !DIGlobalVariable(scope: null, file: !42, line: 26, type: !77, isLocal: true, isDefinition: true)
!77 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 488, elements: !78)
!78 = !{!79}
!79 = !DISubrange(count: 61)
!80 = !DIGlobalVariableExpression(var: !81, expr: !DIExpression())
!81 = distinct !DIGlobalVariable(scope: null, file: !42, line: 26, type: !82, isLocal: true, isDefinition: true)
!82 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 440, elements: !83)
!83 = !{!84}
!84 = !DISubrange(count: 55)
!85 = !{i32 7, !"Dwarf Version", i32 5}
!86 = !{i32 2, !"Debug Info Version", i32 3}
!87 = !{i32 1, !"wchar_size", i32 4}
!88 = !{i32 1, !"min_enum_size", i32 4}
!89 = !{i32 8, !"PIC Level", i32 2}
!90 = !{i32 7, !"PIE Level", i32 2}
!91 = !{i32 7, !"frame-pointer", i32 2}
!92 = !{!"Debian clang version 19.1.7 (3+b1)"}
!93 = distinct !DISubprogram(name: "init", scope: !19, file: !19, line: 56, type: !94, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!94 = !DISubroutineType(types: !95)
!95 = !{null}
!96 = !DILocation(line: 58, column: 1, scope: !93)
!97 = distinct !DISubprogram(name: "post", scope: !19, file: !19, line: 65, type: !94, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!98 = !DILocation(line: 67, column: 1, scope: !97)
!99 = distinct !DISubprogram(name: "fini", scope: !19, file: !19, line: 74, type: !94, scopeLine: 75, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!100 = !DILocation(line: 76, column: 1, scope: !99)
!101 = distinct !DISubprogram(name: "cs", scope: !19, file: !19, line: 92, type: !94, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!102 = !DILocation(line: 94, column: 11, scope: !101)
!103 = !DILocation(line: 95, column: 11, scope: !101)
!104 = !DILocation(line: 96, column: 1, scope: !101)
!105 = distinct !DISubprogram(name: "check", scope: !19, file: !19, line: 98, type: !94, scopeLine: 99, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!106 = !DILocation(line: 100, column: 5, scope: !107)
!107 = distinct !DILexicalBlock(scope: !108, file: !19, line: 100, column: 5)
!108 = distinct !DILexicalBlock(scope: !105, file: !19, line: 100, column: 5)
!109 = !DILocation(line: 100, column: 5, scope: !108)
!110 = !DILocation(line: 101, column: 5, scope: !111)
!111 = distinct !DILexicalBlock(scope: !112, file: !19, line: 101, column: 5)
!112 = distinct !DILexicalBlock(scope: !105, file: !19, line: 101, column: 5)
!113 = !DILocation(line: 101, column: 5, scope: !112)
!114 = !DILocation(line: 102, column: 1, scope: !105)
!115 = distinct !DISubprogram(name: "main", scope: !19, file: !19, line: 137, type: !116, scopeLine: 138, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !119)
!116 = !DISubroutineType(types: !117)
!117 = !{!118}
!118 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!119 = !{}
!120 = !DILocalVariable(name: "t", scope: !115, file: !19, line: 139, type: !121)
!121 = !DICompositeType(tag: DW_TAG_array_type, baseType: !122, size: 96, elements: !125)
!122 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !123, line: 27, baseType: !124)
!123 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!124 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!125 = !{!126}
!126 = !DISubrange(count: 3)
!127 = !DILocation(line: 139, column: 15, scope: !115)
!128 = !DILocation(line: 147, column: 5, scope: !115)
!129 = !DILocation(line: 149, column: 5, scope: !115)
!130 = !DILocalVariable(name: "i", scope: !131, file: !19, line: 150, type: !6)
!131 = distinct !DILexicalBlock(scope: !115, file: !19, line: 150, column: 5)
!132 = !DILocation(line: 150, column: 21, scope: !131)
!133 = !DILocation(line: 150, column: 10, scope: !131)
!134 = !DILocation(line: 150, column: 28, scope: !135)
!135 = distinct !DILexicalBlock(scope: !131, file: !19, line: 150, column: 5)
!136 = !DILocation(line: 150, column: 30, scope: !135)
!137 = !DILocation(line: 150, column: 5, scope: !131)
!138 = !DILocation(line: 151, column: 33, scope: !139)
!139 = distinct !DILexicalBlock(scope: !135, file: !19, line: 150, column: 47)
!140 = !DILocation(line: 151, column: 31, scope: !139)
!141 = !DILocation(line: 151, column: 53, scope: !139)
!142 = !DILocation(line: 151, column: 45, scope: !139)
!143 = !DILocation(line: 151, column: 15, scope: !139)
!144 = !DILocation(line: 152, column: 5, scope: !139)
!145 = !DILocation(line: 150, column: 43, scope: !135)
!146 = !DILocation(line: 150, column: 5, scope: !135)
!147 = distinct !{!147, !137, !148, !149}
!148 = !DILocation(line: 152, column: 5, scope: !131)
!149 = !{!"llvm.loop.mustprogress"}
!150 = !DILocation(line: 154, column: 5, scope: !115)
!151 = !DILocation(line: 156, column: 5, scope: !115)
!152 = !DILocalVariable(name: "i", scope: !153, file: !19, line: 157, type: !6)
!153 = distinct !DILexicalBlock(scope: !115, file: !19, line: 157, column: 5)
!154 = !DILocation(line: 157, column: 21, scope: !153)
!155 = !DILocation(line: 157, column: 10, scope: !153)
!156 = !DILocation(line: 157, column: 28, scope: !157)
!157 = distinct !DILexicalBlock(scope: !153, file: !19, line: 157, column: 5)
!158 = !DILocation(line: 157, column: 30, scope: !157)
!159 = !DILocation(line: 157, column: 5, scope: !153)
!160 = !DILocation(line: 158, column: 30, scope: !161)
!161 = distinct !DILexicalBlock(scope: !157, file: !19, line: 157, column: 47)
!162 = !DILocation(line: 158, column: 28, scope: !161)
!163 = !DILocation(line: 158, column: 15, scope: !161)
!164 = !DILocation(line: 159, column: 5, scope: !161)
!165 = !DILocation(line: 157, column: 43, scope: !157)
!166 = !DILocation(line: 157, column: 5, scope: !157)
!167 = distinct !{!167, !159, !168, !149}
!168 = !DILocation(line: 159, column: 5, scope: !153)
!169 = !DILocation(line: 166, column: 5, scope: !115)
!170 = !DILocation(line: 167, column: 5, scope: !115)
!171 = !DILocation(line: 169, column: 5, scope: !115)
!172 = distinct !DISubprogram(name: "verification_loop_bound", scope: !173, file: !173, line: 79, type: !174, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!173 = !DIFile(filename: "libvsync/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "692d84b0ec631f75349f61ab8937035c")
!174 = !DISubroutineType(types: !175)
!175 = !{null, !11}
!176 = !DILocalVariable(name: "bound", arg: 1, scope: !172, file: !173, line: 79, type: !11)
!177 = !DILocation(line: 79, column: 35, scope: !172)
!178 = !DILocation(line: 81, column: 27, scope: !172)
!179 = !DILocation(line: 81, column: 5, scope: !172)
!180 = !DILocation(line: 82, column: 1, scope: !172)
!181 = distinct !DISubprogram(name: "run", scope: !19, file: !19, line: 112, type: !182, scopeLine: 113, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!182 = !DISubroutineType(types: !183)
!183 = !{!5, !5}
!184 = !DILocalVariable(name: "arg", arg: 1, scope: !181, file: !19, line: 112, type: !5)
!185 = !DILocation(line: 112, column: 11, scope: !181)
!186 = !DILocalVariable(name: "tid", scope: !181, file: !19, line: 114, type: !11)
!187 = !DILocation(line: 114, column: 15, scope: !181)
!188 = !DILocation(line: 114, column: 33, scope: !181)
!189 = !DILocation(line: 114, column: 21, scope: !181)
!190 = !DILocation(line: 118, column: 5, scope: !181)
!191 = !DILocalVariable(name: "i", scope: !192, file: !19, line: 119, type: !118)
!192 = distinct !DILexicalBlock(scope: !181, file: !19, line: 119, column: 5)
!193 = !DILocation(line: 119, column: 14, scope: !192)
!194 = !DILocation(line: 119, column: 10, scope: !192)
!195 = !DILocation(line: 119, column: 21, scope: !196)
!196 = distinct !DILexicalBlock(scope: !192, file: !19, line: 119, column: 5)
!197 = !DILocation(line: 119, column: 23, scope: !196)
!198 = !DILocation(line: 119, column: 28, scope: !196)
!199 = !DILocation(line: 119, column: 31, scope: !196)
!200 = !DILocation(line: 0, scope: !196)
!201 = !DILocation(line: 119, column: 5, scope: !192)
!202 = !DILocation(line: 123, column: 9, scope: !203)
!203 = distinct !DILexicalBlock(scope: !196, file: !19, line: 119, column: 63)
!204 = !DILocalVariable(name: "j", scope: !205, file: !19, line: 124, type: !118)
!205 = distinct !DILexicalBlock(scope: !203, file: !19, line: 124, column: 9)
!206 = !DILocation(line: 124, column: 18, scope: !205)
!207 = !DILocation(line: 124, column: 14, scope: !205)
!208 = !DILocation(line: 124, column: 25, scope: !209)
!209 = distinct !DILexicalBlock(scope: !205, file: !19, line: 124, column: 9)
!210 = !DILocation(line: 124, column: 27, scope: !209)
!211 = !DILocation(line: 124, column: 32, scope: !209)
!212 = !DILocation(line: 124, column: 35, scope: !209)
!213 = !DILocation(line: 0, scope: !209)
!214 = !DILocation(line: 124, column: 9, scope: !205)
!215 = !DILocation(line: 125, column: 21, scope: !216)
!216 = distinct !DILexicalBlock(scope: !209, file: !19, line: 124, column: 67)
!217 = !DILocation(line: 125, column: 13, scope: !216)
!218 = !DILocation(line: 126, column: 13, scope: !216)
!219 = !DILocation(line: 127, column: 9, scope: !216)
!220 = !DILocation(line: 124, column: 63, scope: !209)
!221 = !DILocation(line: 124, column: 9, scope: !209)
!222 = distinct !{!222, !214, !223, !149}
!223 = !DILocation(line: 127, column: 9, scope: !205)
!224 = !DILocation(line: 128, column: 9, scope: !203)
!225 = !DILocalVariable(name: "j", scope: !226, file: !19, line: 129, type: !118)
!226 = distinct !DILexicalBlock(scope: !203, file: !19, line: 129, column: 9)
!227 = !DILocation(line: 129, column: 18, scope: !226)
!228 = !DILocation(line: 129, column: 14, scope: !226)
!229 = !DILocation(line: 129, column: 25, scope: !230)
!230 = distinct !DILexicalBlock(scope: !226, file: !19, line: 129, column: 9)
!231 = !DILocation(line: 129, column: 27, scope: !230)
!232 = !DILocation(line: 129, column: 32, scope: !230)
!233 = !DILocation(line: 129, column: 35, scope: !230)
!234 = !DILocation(line: 0, scope: !230)
!235 = !DILocation(line: 129, column: 9, scope: !226)
!236 = !DILocation(line: 130, column: 21, scope: !237)
!237 = distinct !DILexicalBlock(scope: !230, file: !19, line: 129, column: 67)
!238 = !DILocation(line: 130, column: 13, scope: !237)
!239 = !DILocation(line: 131, column: 9, scope: !237)
!240 = !DILocation(line: 129, column: 63, scope: !230)
!241 = !DILocation(line: 129, column: 9, scope: !230)
!242 = distinct !{!242, !235, !243, !149}
!243 = !DILocation(line: 131, column: 9, scope: !226)
!244 = !DILocation(line: 132, column: 5, scope: !203)
!245 = !DILocation(line: 119, column: 59, scope: !196)
!246 = !DILocation(line: 119, column: 5, scope: !196)
!247 = distinct !{!247, !201, !248, !149}
!248 = !DILocation(line: 132, column: 5, scope: !192)
!249 = !DILocation(line: 133, column: 5, scope: !181)
!250 = distinct !DISubprogram(name: "acquire", scope: !40, file: !40, line: 14, type: !174, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !119)
!251 = !DILocalVariable(name: "tid", arg: 1, scope: !250, file: !40, line: 14, type: !11)
!252 = !DILocation(line: 14, column: 19, scope: !250)
!253 = !DILocation(line: 16, column: 9, scope: !254)
!254 = distinct !DILexicalBlock(scope: !250, file: !40, line: 16, column: 9)
!255 = !DILocation(line: 16, column: 13, scope: !254)
!256 = !DILocation(line: 16, column: 9, scope: !250)
!257 = !DILocation(line: 17, column: 9, scope: !258)
!258 = distinct !DILexicalBlock(scope: !259, file: !40, line: 17, column: 9)
!259 = distinct !DILexicalBlock(scope: !254, file: !40, line: 16, column: 30)
!260 = !DILocation(line: 17, column: 9, scope: !261)
!261 = distinct !DILexicalBlock(scope: !258, file: !40, line: 17, column: 9)
!262 = !DILocation(line: 17, column: 61, scope: !263)
!263 = distinct !DILexicalBlock(scope: !261, file: !40, line: 17, column: 60)
!264 = distinct !{!264, !257, !265, !149}
!265 = !DILocation(line: 17, column: 61, scope: !258)
!266 = !DILocation(line: 18, column: 5, scope: !259)
!267 = !DILocation(line: 19, column: 37, scope: !268)
!268 = distinct !DILexicalBlock(scope: !254, file: !40, line: 18, column: 12)
!269 = !DILocation(line: 19, column: 9, scope: !268)
!270 = !DILocation(line: 21, column: 1, scope: !250)
!271 = distinct !DISubprogram(name: "verification_loop_begin", scope: !173, file: !173, line: 28, type: !94, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!272 = !DILocation(line: 31, column: 1, scope: !271)
!273 = distinct !DISubprogram(name: "verification_spin_start", scope: !173, file: !173, line: 33, type: !94, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!274 = !DILocation(line: 36, column: 1, scope: !273)
!275 = distinct !DISubprogram(name: "rec_spinlock_tryacquire", scope: !42, file: !42, line: 26, type: !276, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!276 = !DISubroutineType(types: !277)
!277 = !{!278, !280, !11}
!278 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !7, line: 44, baseType: !279)
!279 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!280 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !41, size: 32)
!281 = !DILocalVariable(name: "l", arg: 1, scope: !275, file: !42, line: 26, type: !280)
!282 = !DILocation(line: 26, column: 1, scope: !275)
!283 = !DILocalVariable(name: "id", arg: 2, scope: !275, file: !42, line: 26, type: !11)
!284 = !DILocalVariable(name: "owner", scope: !275, file: !42, line: 26, type: !11)
!285 = !DILocation(line: 26, column: 1, scope: !286)
!286 = distinct !DILexicalBlock(scope: !287, file: !42, line: 26, column: 1)
!287 = distinct !DILexicalBlock(scope: !275, file: !42, line: 26, column: 1)
!288 = !DILocation(line: 26, column: 1, scope: !287)
!289 = !DILocation(line: 26, column: 1, scope: !290)
!290 = distinct !DILexicalBlock(scope: !275, file: !42, line: 26, column: 1)
!291 = !DILocation(line: 26, column: 1, scope: !292)
!292 = distinct !DILexicalBlock(scope: !290, file: !42, line: 26, column: 1)
!293 = !DILocation(line: 26, column: 1, scope: !294)
!294 = distinct !DILexicalBlock(scope: !275, file: !42, line: 26, column: 1)
!295 = !DILocation(line: 26, column: 1, scope: !296)
!296 = distinct !DILexicalBlock(scope: !294, file: !42, line: 26, column: 1)
!297 = !DILocation(line: 26, column: 1, scope: !298)
!298 = distinct !DILexicalBlock(scope: !275, file: !42, line: 26, column: 1)
!299 = !DILocation(line: 26, column: 1, scope: !300)
!300 = distinct !DILexicalBlock(scope: !298, file: !42, line: 26, column: 1)
!301 = distinct !DISubprogram(name: "verification_spin_end", scope: !173, file: !173, line: 38, type: !302, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!302 = !DISubroutineType(types: !303)
!303 = !{null, !118}
!304 = !DILocalVariable(name: "v", arg: 1, scope: !301, file: !173, line: 38, type: !118)
!305 = !DILocation(line: 38, column: 27, scope: !301)
!306 = !DILocation(line: 41, column: 1, scope: !301)
!307 = distinct !DISubprogram(name: "rec_spinlock_acquire", scope: !42, file: !42, line: 26, type: !308, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!308 = !DISubroutineType(types: !309)
!309 = !{null, !280, !11}
!310 = !DILocalVariable(name: "l", arg: 1, scope: !307, file: !42, line: 26, type: !280)
!311 = !DILocation(line: 26, column: 1, scope: !307)
!312 = !DILocalVariable(name: "id", arg: 2, scope: !307, file: !42, line: 26, type: !11)
!313 = !DILocation(line: 26, column: 1, scope: !314)
!314 = distinct !DILexicalBlock(scope: !315, file: !42, line: 26, column: 1)
!315 = distinct !DILexicalBlock(scope: !307, file: !42, line: 26, column: 1)
!316 = !DILocation(line: 26, column: 1, scope: !315)
!317 = !DILocation(line: 26, column: 1, scope: !318)
!318 = distinct !DILexicalBlock(scope: !307, file: !42, line: 26, column: 1)
!319 = !DILocation(line: 26, column: 1, scope: !320)
!320 = distinct !DILexicalBlock(scope: !318, file: !42, line: 26, column: 1)
!321 = distinct !DISubprogram(name: "release", scope: !40, file: !40, line: 24, type: !174, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !119)
!322 = !DILocalVariable(name: "tid", arg: 1, scope: !321, file: !40, line: 24, type: !11)
!323 = !DILocation(line: 24, column: 19, scope: !321)
!324 = !DILocation(line: 26, column: 5, scope: !321)
!325 = !DILocation(line: 26, column: 5, scope: !326)
!326 = distinct !DILexicalBlock(scope: !321, file: !40, line: 26, column: 5)
!327 = !DILocation(line: 26, column: 5, scope: !328)
!328 = distinct !DILexicalBlock(scope: !326, file: !40, line: 26, column: 5)
!329 = !DILocation(line: 26, column: 5, scope: !330)
!330 = distinct !DILexicalBlock(scope: !328, file: !40, line: 26, column: 5)
!331 = !DILocation(line: 27, column: 5, scope: !321)
!332 = !DILocation(line: 28, column: 1, scope: !321)
!333 = distinct !DISubprogram(name: "rec_spinlock_release", scope: !42, file: !42, line: 26, type: !334, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!334 = !DISubroutineType(types: !335)
!335 = !{null, !280}
!336 = !DILocalVariable(name: "l", arg: 1, scope: !333, file: !42, line: 26, type: !280)
!337 = !DILocation(line: 26, column: 1, scope: !333)
!338 = !DILocation(line: 26, column: 1, scope: !339)
!339 = distinct !DILexicalBlock(scope: !333, file: !42, line: 26, column: 1)
!340 = !DILocation(line: 26, column: 1, scope: !341)
!341 = distinct !DILexicalBlock(scope: !339, file: !42, line: 26, column: 1)
!342 = !DILocation(line: 26, column: 1, scope: !343)
!343 = distinct !DILexicalBlock(scope: !339, file: !42, line: 26, column: 1)
!344 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !345, file: !345, line: 201, type: !346, scopeLine: 202, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!345 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "e869ed6c255b7830945962ef2e0d4533")
!346 = !DISubroutineType(types: !347)
!347 = !{!11, !348}
!348 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !51, size: 32)
!349 = !DILocalVariable(name: "a", arg: 1, scope: !344, file: !345, line: 201, type: !348)
!350 = !DILocation(line: 201, column: 33, scope: !344)
!351 = !DILocation(line: 203, column: 5, scope: !344)
!352 = !{i64 2147939336}
!353 = !DILocalVariable(name: "tmp", scope: !344, file: !345, line: 204, type: !11)
!354 = !DILocation(line: 204, column: 15, scope: !344)
!355 = !DILocation(line: 205, column: 10, scope: !344)
!356 = !DILocation(line: 205, column: 13, scope: !344)
!357 = !DILocation(line: 204, column: 32, scope: !344)
!358 = !DILocation(line: 206, column: 5, scope: !344)
!359 = !{i64 2147939382}
!360 = !DILocation(line: 207, column: 12, scope: !344)
!361 = !DILocation(line: 207, column: 5, scope: !344)
!362 = distinct !DISubprogram(name: "caslock_tryacquire", scope: !47, file: !47, line: 59, type: !363, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!363 = !DISubroutineType(types: !364)
!364 = !{!278, !365}
!365 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 32)
!366 = !DILocalVariable(name: "l", arg: 1, scope: !362, file: !47, line: 59, type: !365)
!367 = !DILocation(line: 59, column: 31, scope: !362)
!368 = !DILocation(line: 61, column: 35, scope: !362)
!369 = !DILocation(line: 61, column: 38, scope: !362)
!370 = !DILocation(line: 61, column: 12, scope: !362)
!371 = !DILocation(line: 61, column: 50, scope: !362)
!372 = !DILocation(line: 61, column: 5, scope: !362)
!373 = distinct !DISubprogram(name: "vatomic32_write_rlx", scope: !345, file: !345, line: 459, type: !374, scopeLine: 460, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!374 = !DISubroutineType(types: !375)
!375 = !{null, !348, !11}
!376 = !DILocalVariable(name: "a", arg: 1, scope: !373, file: !345, line: 459, type: !348)
!377 = !DILocation(line: 459, column: 34, scope: !373)
!378 = !DILocalVariable(name: "v", arg: 2, scope: !373, file: !345, line: 459, type: !11)
!379 = !DILocation(line: 459, column: 47, scope: !373)
!380 = !DILocation(line: 461, column: 5, scope: !373)
!381 = !{i64 2147940848}
!382 = !DILocation(line: 462, column: 23, scope: !373)
!383 = !DILocation(line: 462, column: 26, scope: !373)
!384 = !DILocation(line: 462, column: 30, scope: !373)
!385 = !DILocation(line: 462, column: 5, scope: !373)
!386 = !DILocation(line: 463, column: 5, scope: !373)
!387 = !{i64 2147940894}
!388 = !DILocation(line: 464, column: 1, scope: !373)
!389 = distinct !DISubprogram(name: "vatomic32_cmpxchg_acq", scope: !345, file: !345, line: 1110, type: !390, scopeLine: 1111, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!390 = !DISubroutineType(types: !391)
!391 = !{!11, !348, !11, !11}
!392 = !DILocalVariable(name: "a", arg: 1, scope: !389, file: !345, line: 1110, type: !348)
!393 = !DILocation(line: 1110, column: 36, scope: !389)
!394 = !DILocalVariable(name: "e", arg: 2, scope: !389, file: !345, line: 1110, type: !11)
!395 = !DILocation(line: 1110, column: 49, scope: !389)
!396 = !DILocalVariable(name: "v", arg: 3, scope: !389, file: !345, line: 1110, type: !11)
!397 = !DILocation(line: 1110, column: 62, scope: !389)
!398 = !DILocalVariable(name: "exp", scope: !389, file: !345, line: 1112, type: !11)
!399 = !DILocation(line: 1112, column: 15, scope: !389)
!400 = !DILocation(line: 1112, column: 32, scope: !389)
!401 = !DILocation(line: 1113, column: 5, scope: !389)
!402 = !{i64 2147944532}
!403 = !DILocation(line: 1114, column: 34, scope: !389)
!404 = !DILocation(line: 1114, column: 37, scope: !389)
!405 = !DILocation(line: 1114, column: 58, scope: !389)
!406 = !DILocation(line: 1114, column: 5, scope: !389)
!407 = !DILocation(line: 1117, column: 5, scope: !389)
!408 = !{i64 2147944586}
!409 = !DILocation(line: 1118, column: 12, scope: !389)
!410 = !DILocation(line: 1118, column: 5, scope: !389)
!411 = distinct !DISubprogram(name: "caslock_acquire", scope: !47, file: !47, line: 47, type: !412, scopeLine: 48, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!412 = !DISubroutineType(types: !413)
!413 = !{null, !365}
!414 = !DILocalVariable(name: "l", arg: 1, scope: !411, file: !47, line: 47, type: !365)
!415 = !DILocation(line: 47, column: 28, scope: !411)
!416 = !DILocation(line: 49, column: 33, scope: !411)
!417 = !DILocation(line: 49, column: 36, scope: !411)
!418 = !DILocation(line: 49, column: 5, scope: !411)
!419 = !DILocation(line: 50, column: 1, scope: !411)
!420 = distinct !DISubprogram(name: "vatomic32_await_eq_set_acq", scope: !421, file: !421, line: 7488, type: !390, scopeLine: 7489, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!421 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "c23435a61c20c52067ad3a797590fbbd")
!422 = !DILocalVariable(name: "a", arg: 1, scope: !420, file: !421, line: 7488, type: !348)
!423 = !DILocation(line: 7488, column: 41, scope: !420)
!424 = !DILocalVariable(name: "c", arg: 2, scope: !420, file: !421, line: 7488, type: !11)
!425 = !DILocation(line: 7488, column: 54, scope: !420)
!426 = !DILocalVariable(name: "v", arg: 3, scope: !420, file: !421, line: 7488, type: !11)
!427 = !DILocation(line: 7488, column: 67, scope: !420)
!428 = !DILocation(line: 7490, column: 5, scope: !420)
!429 = !DILocation(line: 7491, column: 38, scope: !430)
!430 = distinct !DILexicalBlock(scope: !420, file: !421, line: 7490, column: 8)
!431 = !DILocation(line: 7491, column: 41, scope: !430)
!432 = !DILocation(line: 7491, column: 15, scope: !430)
!433 = !DILocation(line: 7492, column: 5, scope: !430)
!434 = !DILocation(line: 7492, column: 36, scope: !420)
!435 = !DILocation(line: 7492, column: 39, scope: !420)
!436 = !DILocation(line: 7492, column: 42, scope: !420)
!437 = !DILocation(line: 7492, column: 14, scope: !420)
!438 = !DILocation(line: 7492, column: 48, scope: !420)
!439 = !DILocation(line: 7492, column: 45, scope: !420)
!440 = distinct !{!440, !428, !441, !149}
!441 = !DILocation(line: 7492, column: 49, scope: !420)
!442 = !DILocation(line: 7493, column: 12, scope: !420)
!443 = !DILocation(line: 7493, column: 5, scope: !420)
!444 = distinct !DISubprogram(name: "vatomic32_await_eq_rlx", scope: !421, file: !421, line: 4407, type: !445, scopeLine: 4408, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!445 = !DISubroutineType(types: !446)
!446 = !{!11, !348, !11}
!447 = !DILocalVariable(name: "a", arg: 1, scope: !444, file: !421, line: 4407, type: !348)
!448 = !DILocation(line: 4407, column: 37, scope: !444)
!449 = !DILocalVariable(name: "c", arg: 2, scope: !444, file: !421, line: 4407, type: !11)
!450 = !DILocation(line: 4407, column: 50, scope: !444)
!451 = !DILocalVariable(name: "ret", scope: !444, file: !421, line: 4409, type: !11)
!452 = !DILocation(line: 4409, column: 15, scope: !444)
!453 = !DILocation(line: 4409, column: 21, scope: !444)
!454 = !DILocalVariable(name: "o", scope: !444, file: !421, line: 4410, type: !11)
!455 = !DILocation(line: 4410, column: 15, scope: !444)
!456 = !DILocation(line: 4411, column: 5, scope: !457)
!457 = distinct !DILexicalBlock(scope: !444, file: !421, line: 4411, column: 5)
!458 = !DILocation(line: 4411, column: 5, scope: !459)
!459 = distinct !DILexicalBlock(scope: !457, file: !421, line: 4411, column: 5)
!460 = !DILocation(line: 4412, column: 9, scope: !461)
!461 = distinct !DILexicalBlock(scope: !459, file: !421, line: 4411, column: 52)
!462 = !DILocation(line: 4412, column: 9, scope: !463)
!463 = distinct !DILexicalBlock(scope: !461, file: !421, line: 4412, column: 9)
!464 = !DILocation(line: 4413, column: 15, scope: !461)
!465 = !DILocation(line: 4413, column: 13, scope: !461)
!466 = !DILocation(line: 4414, column: 5, scope: !461)
!467 = distinct !{!467, !456, !468, !149}
!468 = !DILocation(line: 4414, column: 5, scope: !457)
!469 = !DILocation(line: 4415, column: 12, scope: !444)
!470 = !DILocation(line: 4415, column: 5, scope: !444)
!471 = distinct !DISubprogram(name: "caslock_release", scope: !47, file: !47, line: 69, type: !412, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!472 = !DILocalVariable(name: "l", arg: 1, scope: !471, file: !47, line: 69, type: !365)
!473 = !DILocation(line: 69, column: 28, scope: !471)
!474 = !DILocation(line: 71, column: 26, scope: !471)
!475 = !DILocation(line: 71, column: 29, scope: !471)
!476 = !DILocation(line: 71, column: 5, scope: !471)
!477 = !DILocation(line: 72, column: 1, scope: !471)
!478 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !345, file: !345, line: 446, type: !374, scopeLine: 447, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!479 = !DILocalVariable(name: "a", arg: 1, scope: !478, file: !345, line: 446, type: !348)
!480 = !DILocation(line: 446, column: 34, scope: !478)
!481 = !DILocalVariable(name: "v", arg: 2, scope: !478, file: !345, line: 446, type: !11)
!482 = !DILocation(line: 446, column: 47, scope: !478)
!483 = !DILocation(line: 448, column: 5, scope: !478)
!484 = !{i64 2147940764}
!485 = !DILocation(line: 449, column: 23, scope: !478)
!486 = !DILocation(line: 449, column: 26, scope: !478)
!487 = !DILocation(line: 449, column: 30, scope: !478)
!488 = !DILocation(line: 449, column: 5, scope: !478)
!489 = !DILocation(line: 450, column: 5, scope: !478)
!490 = !{i64 2147940810}
!491 = !DILocation(line: 451, column: 1, scope: !478)
