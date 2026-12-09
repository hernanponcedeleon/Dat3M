; ModuleID = '/opt/libvsync/test/spinlock/rec_spinlock.c'
source_filename = "/opt/libvsync/test/spinlock/rec_spinlock.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.rec_spinlock_s = type { %struct.caslock_s, %struct.vatomic32_s, i32, [116 x i8] }
%struct.caslock_s = type { %struct.vatomic32_s }
%struct.vatomic32_s = type { i32 }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !58
@.str = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !12
@.str.1 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/test/include/test/boilerplate/lock.h\00", align 1, !dbg !19
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !24
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (3 + 0 + 1)\00", align 1, !dbg !28
@lock = dso_local global %struct.rec_spinlock_s { %struct.caslock_s zeroinitializer, %struct.vatomic32_s { i32 -1 }, i32 0, [116 x i8] undef }, align 128, !dbg !33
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
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 117, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !106
  unreachable, !dbg !106

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !110
  %8 = icmp eq i32 %7, 4, !dbg !110
  br i1 %8, label %9, label %10, !dbg !113

9:                                                ; preds = %6
  br label %11, !dbg !113

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 118, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !110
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
    #dbg_declare(ptr %3, !129, !DIExpression(), !131)
  store i32 0, ptr %3, align 4, !dbg !131
  br label %5, !dbg !132

5:                                                ; preds = %14, %0
  %6 = load i32, ptr %3, align 4, !dbg !133
  %7 = icmp ult i32 %6, 3, !dbg !135
  br i1 %7, label %8, label %17, !dbg !136

8:                                                ; preds = %5
  %9 = load i32, ptr %3, align 4, !dbg !137
  %10 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %9, !dbg !139
  %11 = load i32, ptr %3, align 4, !dbg !140
  %12 = inttoptr i32 %11 to ptr, !dbg !141
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #5, !dbg !142
  br label %14, !dbg !143

14:                                               ; preds = %8
  %15 = load i32, ptr %3, align 4, !dbg !144
  %16 = add i32 %15, 1, !dbg !144
  store i32 %16, ptr %3, align 4, !dbg !144
  br label %5, !dbg !145, !llvm.loop !146

17:                                               ; preds = %5
  call void @post(), !dbg !149
    #dbg_declare(ptr %4, !150, !DIExpression(), !152)
  store i32 0, ptr %4, align 4, !dbg !152
  br label %18, !dbg !153

18:                                               ; preds = %26, %17
  %19 = load i32, ptr %4, align 4, !dbg !154
  %20 = icmp ult i32 %19, 3, !dbg !156
  br i1 %20, label %21, label %29, !dbg !157

21:                                               ; preds = %18
  %22 = load i32, ptr %4, align 4, !dbg !158
  %23 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %22, !dbg !160
  %24 = load i32, ptr %23, align 4, !dbg !160
  %25 = call i32 @pthread_join(i32 noundef %24, ptr noundef null), !dbg !161
  br label %26, !dbg !162

26:                                               ; preds = %21
  %27 = load i32, ptr %4, align 4, !dbg !163
  %28 = add i32 %27, 1, !dbg !163
  store i32 %28, ptr %4, align 4, !dbg !163
  br label %18, !dbg !164, !llvm.loop !165

29:                                               ; preds = %18
  call void @check(), !dbg !167
  call void @fini(), !dbg !168
  ret i32 0, !dbg !169
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define internal ptr @run(ptr noundef %0) #0 !dbg !170 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !173, !DIExpression(), !174)
    #dbg_declare(ptr %3, !175, !DIExpression(), !176)
  %7 = load ptr, ptr %2, align 4, !dbg !177
  %8 = ptrtoint ptr %7 to i32, !dbg !178
  store i32 %8, ptr %3, align 4, !dbg !176
    #dbg_declare(ptr %4, !179, !DIExpression(), !181)
  store i32 0, ptr %4, align 4, !dbg !181
  br label %9, !dbg !182

9:                                                ; preds = %64, %1
  %10 = load i32, ptr %4, align 4, !dbg !183
  %11 = icmp eq i32 %10, 0, !dbg !185
  br i1 %11, label %21, label %12, !dbg !186

12:                                               ; preds = %9
  %13 = load i32, ptr %4, align 4, !dbg !187
  %14 = icmp eq i32 %13, 1, !dbg !187
  br i1 %14, label %15, label %19, !dbg !187

15:                                               ; preds = %12
  %16 = load i32, ptr %3, align 4, !dbg !187
  %17 = add i32 %16, 1, !dbg !187
  %18 = icmp ult i32 %17, 1, !dbg !187
  br label %19

19:                                               ; preds = %15, %12
  %20 = phi i1 [ false, %12 ], [ %18, %15 ], !dbg !188
  br label %21, !dbg !186

21:                                               ; preds = %19, %9
  %22 = phi i1 [ true, %9 ], [ %20, %19 ]
  br i1 %22, label %23, label %67, !dbg !189

23:                                               ; preds = %21
    #dbg_declare(ptr %5, !190, !DIExpression(), !193)
  store i32 0, ptr %5, align 4, !dbg !193
  br label %24, !dbg !194

24:                                               ; preds = %40, %23
  %25 = load i32, ptr %5, align 4, !dbg !195
  %26 = icmp eq i32 %25, 0, !dbg !197
  br i1 %26, label %36, label %27, !dbg !198

27:                                               ; preds = %24
  %28 = load i32, ptr %5, align 4, !dbg !199
  %29 = icmp eq i32 %28, 1, !dbg !199
  br i1 %29, label %30, label %34, !dbg !199

30:                                               ; preds = %27
  %31 = load i32, ptr %3, align 4, !dbg !199
  %32 = add i32 %31, 1, !dbg !199
  %33 = icmp ult i32 %32, 2, !dbg !199
  br label %34

34:                                               ; preds = %30, %27
  %35 = phi i1 [ false, %27 ], [ %33, %30 ], !dbg !200
  br label %36, !dbg !198

36:                                               ; preds = %34, %24
  %37 = phi i1 [ true, %24 ], [ %35, %34 ]
  br i1 %37, label %38, label %43, !dbg !201

38:                                               ; preds = %36
  %39 = load i32, ptr %3, align 4, !dbg !202
  call void @acquire(i32 noundef %39), !dbg !204
  call void @cs(), !dbg !205
  br label %40, !dbg !206

40:                                               ; preds = %38
  %41 = load i32, ptr %5, align 4, !dbg !207
  %42 = add nsw i32 %41, 1, !dbg !207
  store i32 %42, ptr %5, align 4, !dbg !207
  br label %24, !dbg !208, !llvm.loop !209

43:                                               ; preds = %36
    #dbg_declare(ptr %6, !211, !DIExpression(), !213)
  store i32 0, ptr %6, align 4, !dbg !213
  br label %44, !dbg !214

44:                                               ; preds = %60, %43
  %45 = load i32, ptr %6, align 4, !dbg !215
  %46 = icmp eq i32 %45, 0, !dbg !217
  br i1 %46, label %56, label %47, !dbg !218

47:                                               ; preds = %44
  %48 = load i32, ptr %6, align 4, !dbg !219
  %49 = icmp eq i32 %48, 1, !dbg !219
  br i1 %49, label %50, label %54, !dbg !219

50:                                               ; preds = %47
  %51 = load i32, ptr %3, align 4, !dbg !219
  %52 = add i32 %51, 1, !dbg !219
  %53 = icmp ult i32 %52, 2, !dbg !219
  br label %54

54:                                               ; preds = %50, %47
  %55 = phi i1 [ false, %47 ], [ %53, %50 ], !dbg !220
  br label %56, !dbg !218

56:                                               ; preds = %54, %44
  %57 = phi i1 [ true, %44 ], [ %55, %54 ]
  br i1 %57, label %58, label %63, !dbg !221

58:                                               ; preds = %56
  %59 = load i32, ptr %3, align 4, !dbg !222
  call void @release(i32 noundef %59), !dbg !224
  br label %60, !dbg !225

60:                                               ; preds = %58
  %61 = load i32, ptr %6, align 4, !dbg !226
  %62 = add nsw i32 %61, 1, !dbg !226
  store i32 %62, ptr %6, align 4, !dbg !226
  br label %44, !dbg !227, !llvm.loop !228

63:                                               ; preds = %56
  br label %64, !dbg !230

64:                                               ; preds = %63
  %65 = load i32, ptr %4, align 4, !dbg !231
  %66 = add nsw i32 %65, 1, !dbg !231
  store i32 %66, ptr %4, align 4, !dbg !231
  br label %9, !dbg !232, !llvm.loop !233

67:                                               ; preds = %21
  ret ptr null, !dbg !235
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define dso_local void @acquire(i32 noundef %0) #0 !dbg !236 {
  %2 = alloca i32, align 4
  %3 = alloca i8, align 1
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !239, !DIExpression(), !240)
  %4 = load i32, ptr %2, align 4, !dbg !241
  %5 = icmp eq i32 %4, 2, !dbg !243
  br i1 %5, label %6, label %12, !dbg !244

6:                                                ; preds = %1
    #dbg_declare(ptr %3, !245, !DIExpression(), !249)
  %7 = load i32, ptr %2, align 4, !dbg !250
  %8 = call zeroext i1 @rec_spinlock_tryacquire(ptr noundef @lock, i32 noundef %7), !dbg !251
  %9 = zext i1 %8 to i8, !dbg !249
  store i8 %9, ptr %3, align 1, !dbg !249
  %10 = load i8, ptr %3, align 1, !dbg !252
  %11 = trunc i8 %10 to i1, !dbg !252
  call void @verification_assume(i1 noundef zeroext %11), !dbg !253
  br label %14, !dbg !254

12:                                               ; preds = %1
  %13 = load i32, ptr %2, align 4, !dbg !255
  call void @rec_spinlock_acquire(ptr noundef @lock, i32 noundef %13), !dbg !257
  br label %14

14:                                               ; preds = %12, %6
  ret void, !dbg !258
}

; Function Attrs: noinline nounwind optnone
define internal zeroext i1 @rec_spinlock_tryacquire(ptr noundef %0, i32 noundef %1) #0 !dbg !259 {
  %3 = alloca i1, align 1
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !263, !DIExpression(), !264)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !265, !DIExpression(), !264)
    #dbg_declare(ptr %6, !266, !DIExpression(), !264)
  %7 = load ptr, ptr %4, align 4, !dbg !264
  %8 = getelementptr inbounds %struct.rec_spinlock_s, ptr %7, i32 0, i32 1, !dbg !264
  %9 = call i32 @vatomic32_read_rlx(ptr noundef %8), !dbg !264
  store i32 %9, ptr %6, align 4, !dbg !264
  %10 = load i32, ptr %5, align 4, !dbg !267
  %11 = icmp ne i32 %10, -1, !dbg !267
  br i1 %11, label %12, label %14, !dbg !267

12:                                               ; preds = %2
  br i1 true, label %13, label %14, !dbg !270

13:                                               ; preds = %12
  br label %15, !dbg !270

14:                                               ; preds = %12, %2
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.5, i32 noundef 64, ptr noundef @__PRETTY_FUNCTION__.rec_spinlock_tryacquire) #4, !dbg !267
  unreachable, !dbg !267

15:                                               ; preds = %13
  %16 = load i32, ptr %6, align 4, !dbg !271
  %17 = load i32, ptr %5, align 4, !dbg !271
  %18 = icmp eq i32 %16, %17, !dbg !271
  br i1 %18, label %19, label %24, !dbg !264

19:                                               ; preds = %15
  %20 = load ptr, ptr %4, align 4, !dbg !273
  %21 = getelementptr inbounds %struct.rec_spinlock_s, ptr %20, i32 0, i32 2, !dbg !273
  %22 = load i32, ptr %21, align 8, !dbg !273
  %23 = add i32 %22, 1, !dbg !273
  store i32 %23, ptr %21, align 8, !dbg !273
  store i1 true, ptr %3, align 1, !dbg !273
  br label %37, !dbg !273

24:                                               ; preds = %15
  %25 = load i32, ptr %6, align 4, !dbg !275
  %26 = icmp ne i32 %25, -1, !dbg !275
  br i1 %26, label %27, label %28, !dbg !264

27:                                               ; preds = %24
  store i1 false, ptr %3, align 1, !dbg !277
  br label %37, !dbg !277

28:                                               ; preds = %24
  %29 = load ptr, ptr %4, align 4, !dbg !279
  %30 = getelementptr inbounds %struct.rec_spinlock_s, ptr %29, i32 0, i32 0, !dbg !279
  %31 = call zeroext i1 @caslock_tryacquire(ptr noundef %30), !dbg !279
  br i1 %31, label %33, label %32, !dbg !264

32:                                               ; preds = %28
  store i1 false, ptr %3, align 1, !dbg !281
  br label %37, !dbg !281

33:                                               ; preds = %28
  %34 = load ptr, ptr %4, align 4, !dbg !264
  %35 = getelementptr inbounds %struct.rec_spinlock_s, ptr %34, i32 0, i32 1, !dbg !264
  %36 = load i32, ptr %5, align 4, !dbg !264
  call void @vatomic32_write_rlx(ptr noundef %35, i32 noundef %36), !dbg !264
  store i1 true, ptr %3, align 1, !dbg !264
  br label %37, !dbg !264

37:                                               ; preds = %33, %32, %27, %19
  %38 = load i1, ptr %3, align 1, !dbg !264
  ret i1 %38, !dbg !264
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_assume(i1 noundef zeroext %0) #0 !dbg !283 {
  %2 = alloca i8, align 1
  %3 = zext i1 %0 to i8
  store i8 %3, ptr %2, align 1
    #dbg_declare(ptr %2, !287, !DIExpression(), !288)
  br label %4, !dbg !289

4:                                                ; preds = %1
  br label %5, !dbg !290

5:                                                ; preds = %4
  %6 = load i8, ptr %2, align 1, !dbg !292
  %7 = trunc i8 %6 to i1, !dbg !292
  br label %8, !dbg !292

8:                                                ; preds = %5
  br label %9, !dbg !294

9:                                                ; preds = %8
  br label %10, !dbg !292

10:                                               ; preds = %9
  br label %11, !dbg !290

11:                                               ; preds = %10
  ret void, !dbg !296
}

; Function Attrs: noinline nounwind optnone
define internal void @rec_spinlock_acquire(ptr noundef %0, i32 noundef %1) #0 !dbg !297 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !300, !DIExpression(), !301)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !302, !DIExpression(), !301)
  %5 = load i32, ptr %4, align 4, !dbg !303
  %6 = icmp ne i32 %5, -1, !dbg !303
  br i1 %6, label %7, label %9, !dbg !303

7:                                                ; preds = %2
  br i1 true, label %8, label %9, !dbg !306

8:                                                ; preds = %7
  br label %10, !dbg !306

9:                                                ; preds = %7, %2
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.5, i32 noundef 64, ptr noundef @__PRETTY_FUNCTION__.rec_spinlock_acquire) #4, !dbg !303
  unreachable, !dbg !303

10:                                               ; preds = %8
  %11 = load ptr, ptr %3, align 4, !dbg !307
  %12 = getelementptr inbounds %struct.rec_spinlock_s, ptr %11, i32 0, i32 1, !dbg !307
  %13 = call i32 @vatomic32_read_rlx(ptr noundef %12), !dbg !307
  %14 = load i32, ptr %4, align 4, !dbg !307
  %15 = icmp eq i32 %13, %14, !dbg !307
  br i1 %15, label %16, label %21, !dbg !301

16:                                               ; preds = %10
  %17 = load ptr, ptr %3, align 4, !dbg !309
  %18 = getelementptr inbounds %struct.rec_spinlock_s, ptr %17, i32 0, i32 2, !dbg !309
  %19 = load i32, ptr %18, align 8, !dbg !309
  %20 = add i32 %19, 1, !dbg !309
  store i32 %20, ptr %18, align 8, !dbg !309
  br label %27, !dbg !309

21:                                               ; preds = %10
  %22 = load ptr, ptr %3, align 4, !dbg !301
  %23 = getelementptr inbounds %struct.rec_spinlock_s, ptr %22, i32 0, i32 0, !dbg !301
  call void @caslock_acquire(ptr noundef %23), !dbg !301
  %24 = load ptr, ptr %3, align 4, !dbg !301
  %25 = getelementptr inbounds %struct.rec_spinlock_s, ptr %24, i32 0, i32 1, !dbg !301
  %26 = load i32, ptr %4, align 4, !dbg !301
  call void @vatomic32_write_rlx(ptr noundef %25, i32 noundef %26), !dbg !301
  br label %27, !dbg !301

27:                                               ; preds = %21, %16
  ret void, !dbg !301
}

; Function Attrs: noinline nounwind optnone
define dso_local void @release(i32 noundef %0) #0 !dbg !311 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !312, !DIExpression(), !313)
  br label %3, !dbg !314

3:                                                ; preds = %1
  br label %4, !dbg !315

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !317
  br label %6, !dbg !317

6:                                                ; preds = %4
  br label %7, !dbg !319

7:                                                ; preds = %6
  br label %8, !dbg !317

8:                                                ; preds = %7
  br label %9, !dbg !315

9:                                                ; preds = %8
  call void @rec_spinlock_release(ptr noundef @lock), !dbg !321
  ret void, !dbg !322
}

; Function Attrs: noinline nounwind optnone
define internal void @rec_spinlock_release(ptr noundef %0) #0 !dbg !323 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !326, !DIExpression(), !327)
  %3 = load ptr, ptr %2, align 4, !dbg !328
  %4 = getelementptr inbounds %struct.rec_spinlock_s, ptr %3, i32 0, i32 2, !dbg !328
  %5 = load i32, ptr %4, align 8, !dbg !328
  %6 = icmp eq i32 %5, 0, !dbg !328
  br i1 %6, label %7, label %12, !dbg !327

7:                                                ; preds = %1
  %8 = load ptr, ptr %2, align 4, !dbg !330
  %9 = getelementptr inbounds %struct.rec_spinlock_s, ptr %8, i32 0, i32 1, !dbg !330
  call void @vatomic32_write_rlx(ptr noundef %9, i32 noundef -1), !dbg !330
  %10 = load ptr, ptr %2, align 4, !dbg !330
  %11 = getelementptr inbounds %struct.rec_spinlock_s, ptr %10, i32 0, i32 0, !dbg !330
  call void @caslock_release(ptr noundef %11), !dbg !330
  br label %17, !dbg !330

12:                                               ; preds = %1
  %13 = load ptr, ptr %2, align 4, !dbg !332
  %14 = getelementptr inbounds %struct.rec_spinlock_s, ptr %13, i32 0, i32 2, !dbg !332
  %15 = load i32, ptr %14, align 8, !dbg !332
  %16 = add i32 %15, -1, !dbg !332
  store i32 %16, ptr %14, align 8, !dbg !332
  br label %17

17:                                               ; preds = %12, %7
  ret void, !dbg !327
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !334 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !340, !DIExpression(), !341)
    #dbg_declare(ptr %3, !342, !DIExpression(), !343)
  %4 = load ptr, ptr %2, align 4, !dbg !344
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !345
  %6 = call i32 asm sideeffect "ldr $0, $1 \0A\0A", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #5, !dbg !346, !srcloc !347
  store i32 %6, ptr %3, align 4, !dbg !346
  %7 = load i32, ptr %3, align 4, !dbg !348
  ret i32 %7, !dbg !349
}

; Function Attrs: noinline nounwind optnone
define internal zeroext i1 @caslock_tryacquire(ptr noundef %0) #0 !dbg !350 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !354, !DIExpression(), !355)
  %3 = load ptr, ptr %2, align 4, !dbg !356
  %4 = getelementptr inbounds %struct.caslock_s, ptr %3, i32 0, i32 0, !dbg !357
  %5 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %4, i32 noundef 0, i32 noundef 1), !dbg !358
  %6 = icmp eq i32 %5, 0, !dbg !359
  ret i1 %6, !dbg !360
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !361 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !365, !DIExpression(), !366)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !367, !DIExpression(), !368)
  %5 = load i32, ptr %4, align 4, !dbg !369
  %6 = load ptr, ptr %3, align 4, !dbg !370
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !371
  call void asm sideeffect " \0Astr $0, $1\0A \0A", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #5, !dbg !372, !srcloc !373
  ret void, !dbg !374
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_cmpxchg_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !375 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !378, !DIExpression(), !379)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !380, !DIExpression(), !381)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !382, !DIExpression(), !383)
    #dbg_declare(ptr %7, !384, !DIExpression(), !385)
    #dbg_declare(ptr %8, !386, !DIExpression(), !387)
  %9 = load i32, ptr %6, align 4, !dbg !388
  %10 = load i32, ptr %5, align 4, !dbg !389
  %11 = load ptr, ptr %4, align 4, !dbg !390
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !391
  %13 = call { i32, i32 } asm sideeffect " \0A1:\0Aldrex $0, $4\0Acmp $0, $3\0Abne 2f\0Astrex $1, $2, $4\0Acmp $1, #0 \0Abne 1b\0A2:\0Admb ish \0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(i32 %9, i32 %10, ptr elementtype(i32) %12) #5, !dbg !392, !srcloc !393
  %14 = extractvalue { i32, i32 } %13, 0, !dbg !392
  %15 = extractvalue { i32, i32 } %13, 1, !dbg !392
  store i32 %14, ptr %7, align 4, !dbg !392
  store i32 %15, ptr %8, align 4, !dbg !392
  %16 = load i32, ptr %7, align 4, !dbg !394
  ret i32 %16, !dbg !395
}

; Function Attrs: noinline nounwind optnone
define internal void @caslock_acquire(ptr noundef %0) #0 !dbg !396 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !399, !DIExpression(), !400)
  %3 = load ptr, ptr %2, align 4, !dbg !401
  %4 = getelementptr inbounds %struct.caslock_s, ptr %3, i32 0, i32 0, !dbg !402
  %5 = call i32 @vatomic32_await_eq_set_acq(ptr noundef %4, i32 noundef 0, i32 noundef 1), !dbg !403
  ret void, !dbg !404
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_eq_set_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !405 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !407, !DIExpression(), !408)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !409, !DIExpression(), !410)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !411, !DIExpression(), !412)
  br label %7, !dbg !413

7:                                                ; preds = %11, %3
  %8 = load ptr, ptr %4, align 4, !dbg !414
  %9 = load i32, ptr %5, align 4, !dbg !416
  %10 = call i32 @vatomic32_await_eq_rlx(ptr noundef %8, i32 noundef %9), !dbg !417
  br label %11, !dbg !418

11:                                               ; preds = %7
  %12 = load ptr, ptr %4, align 4, !dbg !419
  %13 = load i32, ptr %5, align 4, !dbg !420
  %14 = load i32, ptr %6, align 4, !dbg !421
  %15 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %12, i32 noundef %13, i32 noundef %14), !dbg !422
  %16 = load i32, ptr %5, align 4, !dbg !423
  %17 = icmp ne i32 %15, %16, !dbg !424
  br i1 %17, label %7, label %18, !dbg !418, !llvm.loop !425

18:                                               ; preds = %11
  %19 = load i32, ptr %5, align 4, !dbg !427
  ret i32 %19, !dbg !428
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_eq_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !429 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !432, !DIExpression(), !433)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !434, !DIExpression(), !435)
    #dbg_declare(ptr %5, !436, !DIExpression(), !437)
  %7 = load i32, ptr %4, align 4, !dbg !438
  store i32 %7, ptr %5, align 4, !dbg !437
    #dbg_declare(ptr %6, !439, !DIExpression(), !440)
  store i32 0, ptr %6, align 4, !dbg !440
  br label %8, !dbg !441

8:                                                ; preds = %13, %2
  %9 = load ptr, ptr %3, align 4, !dbg !441
  %10 = call i32 @vatomic32_read_rlx(ptr noundef %9), !dbg !441
  store i32 %10, ptr %6, align 4, !dbg !441
  %11 = load i32, ptr %4, align 4, !dbg !441
  %12 = icmp ne i32 %10, %11, !dbg !441
  br i1 %12, label %13, label %15, !dbg !441

13:                                               ; preds = %8
  call void asm sideeffect "yield", "~{memory}"() #5, !dbg !442, !srcloc !444
  %14 = load i32, ptr %6, align 4, !dbg !445
  store i32 %14, ptr %5, align 4, !dbg !446
  br label %8, !dbg !441, !llvm.loop !447

15:                                               ; preds = %8
  %16 = load i32, ptr %5, align 4, !dbg !449
  ret i32 %16, !dbg !450
}

; Function Attrs: noinline nounwind optnone
define internal void @caslock_release(ptr noundef %0) #0 !dbg !451 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !452, !DIExpression(), !453)
  %3 = load ptr, ptr %2, align 4, !dbg !454
  %4 = getelementptr inbounds %struct.caslock_s, ptr %3, i32 0, i32 0, !dbg !455
  call void @vatomic32_write_rel(ptr noundef %4, i32 noundef 0), !dbg !456
  ret void, !dbg !457
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !458 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !459, !DIExpression(), !460)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !461, !DIExpression(), !462)
  %5 = load i32, ptr %4, align 4, !dbg !463
  %6 = load ptr, ptr %3, align 4, !dbg !464
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !465
  call void asm sideeffect "dmb ish \0Astr $0, $1\0A \0A", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #5, !dbg !466, !srcloc !467
  ret void, !dbg !468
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
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !14, line: 105, type: !51, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !11, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/rec_spinlock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "a765218d90f05bd48cbce35d68a4303e")
!4 = !{!5, !6}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 45, baseType: !8)
!7 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !9, line: 85, baseType: !10)
!9 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!10 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!11 = !{!12, !19, !24, !28, !33, !0, !58, !60, !65, !70, !75, !80}
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(scope: null, file: !14, line: 117, type: !15, isLocal: true, isDefinition: true)
!14 = !DIFile(filename: "libvsync/test/include/test/boilerplate/lock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "626073edf362a45241492ee04d206b12")
!15 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 136, elements: !17)
!16 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!17 = !{!18}
!18 = !DISubrange(count: 17)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(scope: null, file: !14, line: 117, type: !21, isLocal: true, isDefinition: true)
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 408, elements: !22)
!22 = !{!23}
!23 = !DISubrange(count: 51)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !14, line: 117, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 136, elements: !17)
!27 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !16)
!28 = !DIGlobalVariableExpression(var: !29, expr: !DIExpression())
!29 = distinct !DIGlobalVariable(scope: null, file: !14, line: 118, type: !30, isLocal: true, isDefinition: true)
!30 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 176, elements: !31)
!31 = !{!32}
!32 = !DISubrange(count: 22)
!33 = !DIGlobalVariableExpression(var: !34, expr: !DIExpression())
!34 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !35, line: 11, type: !36, isLocal: false, isDefinition: true)
!35 = !DIFile(filename: "libvsync/test/spinlock/rec_spinlock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "a765218d90f05bd48cbce35d68a4303e")
!36 = !DIDerivedType(tag: DW_TAG_typedef, name: "rec_spinlock_t", file: !37, line: 62, baseType: !38)
!37 = !DIFile(filename: "libvsync/include/vsync/spinlock/rec_spinlock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "fd8ee50e6da49a2f34d30b2ad1f8d047")
!38 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rec_spinlock_s", file: !37, line: 62, size: 1024, align: 1024, elements: !39)
!39 = !{!40, !56, !57}
!40 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !38, file: !37, line: 62, baseType: !41, size: 32)
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "caslock_t", file: !42, line: 22, baseType: !43)
!42 = !DIFile(filename: "libvsync/include/vsync/spinlock/caslock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "9bdc916cb4c7f37ddf64021d12109a8a")
!43 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "caslock_s", file: !42, line: 20, size: 32, elements: !44)
!44 = !{!45}
!45 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !43, file: !42, line: 21, baseType: !46, size: 32, align: 32)
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !47, line: 35, baseType: !48)
!47 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!48 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !47, line: 33, size: 32, align: 32, elements: !49)
!49 = !{!50}
!50 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !48, file: !47, line: 34, baseType: !51, size: 32)
!51 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 43, baseType: !52)
!52 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !53, line: 26, baseType: !54)
!53 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!54 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !55, line: 42, baseType: !10)
!55 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!56 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !38, file: !37, line: 62, baseType: !46, size: 32, align: 32, offset: 32)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !38, file: !37, line: 62, baseType: !51, size: 32, offset: 64)
!58 = !DIGlobalVariableExpression(var: !59, expr: !DIExpression())
!59 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !14, line: 106, type: !51, isLocal: true, isDefinition: true)
!60 = !DIGlobalVariableExpression(var: !61, expr: !DIExpression())
!61 = distinct !DIGlobalVariable(scope: null, file: !37, line: 62, type: !62, isLocal: true, isDefinition: true)
!62 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 184, elements: !63)
!63 = !{!64}
!64 = !DISubrange(count: 23)
!65 = !DIGlobalVariableExpression(var: !66, expr: !DIExpression())
!66 = distinct !DIGlobalVariable(scope: null, file: !37, line: 62, type: !67, isLocal: true, isDefinition: true)
!67 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 384, elements: !68)
!68 = !{!69}
!69 = !DISubrange(count: 48)
!70 = !DIGlobalVariableExpression(var: !71, expr: !DIExpression())
!71 = distinct !DIGlobalVariable(scope: null, file: !37, line: 62, type: !72, isLocal: true, isDefinition: true)
!72 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 416, elements: !73)
!73 = !{!74}
!74 = !DISubrange(count: 52)
!75 = !DIGlobalVariableExpression(var: !76, expr: !DIExpression())
!76 = distinct !DIGlobalVariable(scope: null, file: !37, line: 62, type: !77, isLocal: true, isDefinition: true)
!77 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 488, elements: !78)
!78 = !{!79}
!79 = !DISubrange(count: 61)
!80 = !DIGlobalVariableExpression(var: !81, expr: !DIExpression())
!81 = distinct !DIGlobalVariable(scope: null, file: !37, line: 62, type: !82, isLocal: true, isDefinition: true)
!82 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 440, elements: !83)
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
!93 = distinct !DISubprogram(name: "init", scope: !14, file: !14, line: 73, type: !94, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!94 = !DISubroutineType(types: !95)
!95 = !{null}
!96 = !DILocation(line: 75, column: 1, scope: !93)
!97 = distinct !DISubprogram(name: "post", scope: !14, file: !14, line: 82, type: !94, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!98 = !DILocation(line: 84, column: 1, scope: !97)
!99 = distinct !DISubprogram(name: "fini", scope: !14, file: !14, line: 91, type: !94, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!100 = !DILocation(line: 93, column: 1, scope: !99)
!101 = distinct !DISubprogram(name: "cs", scope: !14, file: !14, line: 109, type: !94, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!102 = !DILocation(line: 111, column: 11, scope: !101)
!103 = !DILocation(line: 112, column: 11, scope: !101)
!104 = !DILocation(line: 113, column: 1, scope: !101)
!105 = distinct !DISubprogram(name: "check", scope: !14, file: !14, line: 115, type: !94, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!106 = !DILocation(line: 117, column: 5, scope: !107)
!107 = distinct !DILexicalBlock(scope: !108, file: !14, line: 117, column: 5)
!108 = distinct !DILexicalBlock(scope: !105, file: !14, line: 117, column: 5)
!109 = !DILocation(line: 117, column: 5, scope: !108)
!110 = !DILocation(line: 118, column: 5, scope: !111)
!111 = distinct !DILexicalBlock(scope: !112, file: !14, line: 118, column: 5)
!112 = distinct !DILexicalBlock(scope: !105, file: !14, line: 118, column: 5)
!113 = !DILocation(line: 118, column: 5, scope: !112)
!114 = !DILocation(line: 119, column: 1, scope: !105)
!115 = distinct !DISubprogram(name: "main", scope: !14, file: !14, line: 145, type: !116, scopeLine: 146, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !119)
!116 = !DISubroutineType(types: !117)
!117 = !{!118}
!118 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!119 = !{}
!120 = !DILocalVariable(name: "t", scope: !115, file: !14, line: 147, type: !121)
!121 = !DICompositeType(tag: DW_TAG_array_type, baseType: !122, size: 96, elements: !125)
!122 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !123, line: 27, baseType: !124)
!123 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!124 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!125 = !{!126}
!126 = !DISubrange(count: 3)
!127 = !DILocation(line: 147, column: 15, scope: !115)
!128 = !DILocation(line: 154, column: 5, scope: !115)
!129 = !DILocalVariable(name: "i", scope: !130, file: !14, line: 156, type: !6)
!130 = distinct !DILexicalBlock(scope: !115, file: !14, line: 156, column: 5)
!131 = !DILocation(line: 156, column: 21, scope: !130)
!132 = !DILocation(line: 156, column: 10, scope: !130)
!133 = !DILocation(line: 156, column: 28, scope: !134)
!134 = distinct !DILexicalBlock(scope: !130, file: !14, line: 156, column: 5)
!135 = !DILocation(line: 156, column: 30, scope: !134)
!136 = !DILocation(line: 156, column: 5, scope: !130)
!137 = !DILocation(line: 157, column: 33, scope: !138)
!138 = distinct !DILexicalBlock(scope: !134, file: !14, line: 156, column: 47)
!139 = !DILocation(line: 157, column: 31, scope: !138)
!140 = !DILocation(line: 157, column: 53, scope: !138)
!141 = !DILocation(line: 157, column: 45, scope: !138)
!142 = !DILocation(line: 157, column: 15, scope: !138)
!143 = !DILocation(line: 158, column: 5, scope: !138)
!144 = !DILocation(line: 156, column: 43, scope: !134)
!145 = !DILocation(line: 156, column: 5, scope: !134)
!146 = distinct !{!146, !136, !147, !148}
!147 = !DILocation(line: 158, column: 5, scope: !130)
!148 = !{!"llvm.loop.mustprogress"}
!149 = !DILocation(line: 160, column: 5, scope: !115)
!150 = !DILocalVariable(name: "i", scope: !151, file: !14, line: 162, type: !6)
!151 = distinct !DILexicalBlock(scope: !115, file: !14, line: 162, column: 5)
!152 = !DILocation(line: 162, column: 21, scope: !151)
!153 = !DILocation(line: 162, column: 10, scope: !151)
!154 = !DILocation(line: 162, column: 28, scope: !155)
!155 = distinct !DILexicalBlock(scope: !151, file: !14, line: 162, column: 5)
!156 = !DILocation(line: 162, column: 30, scope: !155)
!157 = !DILocation(line: 162, column: 5, scope: !151)
!158 = !DILocation(line: 163, column: 30, scope: !159)
!159 = distinct !DILexicalBlock(scope: !155, file: !14, line: 162, column: 47)
!160 = !DILocation(line: 163, column: 28, scope: !159)
!161 = !DILocation(line: 163, column: 15, scope: !159)
!162 = !DILocation(line: 164, column: 5, scope: !159)
!163 = !DILocation(line: 162, column: 43, scope: !155)
!164 = !DILocation(line: 162, column: 5, scope: !155)
!165 = distinct !{!165, !157, !166, !148}
!166 = !DILocation(line: 164, column: 5, scope: !151)
!167 = !DILocation(line: 171, column: 5, scope: !115)
!168 = !DILocation(line: 172, column: 5, scope: !115)
!169 = !DILocation(line: 174, column: 5, scope: !115)
!170 = distinct !DISubprogram(name: "run", scope: !14, file: !14, line: 123, type: !171, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!171 = !DISubroutineType(types: !172)
!172 = !{!5, !5}
!173 = !DILocalVariable(name: "arg", arg: 1, scope: !170, file: !14, line: 123, type: !5)
!174 = !DILocation(line: 123, column: 11, scope: !170)
!175 = !DILocalVariable(name: "tid", scope: !170, file: !14, line: 125, type: !51)
!176 = !DILocation(line: 125, column: 15, scope: !170)
!177 = !DILocation(line: 125, column: 33, scope: !170)
!178 = !DILocation(line: 125, column: 21, scope: !170)
!179 = !DILocalVariable(name: "i", scope: !180, file: !14, line: 129, type: !118)
!180 = distinct !DILexicalBlock(scope: !170, file: !14, line: 129, column: 5)
!181 = !DILocation(line: 129, column: 14, scope: !180)
!182 = !DILocation(line: 129, column: 10, scope: !180)
!183 = !DILocation(line: 129, column: 21, scope: !184)
!184 = distinct !DILexicalBlock(scope: !180, file: !14, line: 129, column: 5)
!185 = !DILocation(line: 129, column: 23, scope: !184)
!186 = !DILocation(line: 129, column: 28, scope: !184)
!187 = !DILocation(line: 129, column: 31, scope: !184)
!188 = !DILocation(line: 0, scope: !184)
!189 = !DILocation(line: 129, column: 5, scope: !180)
!190 = !DILocalVariable(name: "j", scope: !191, file: !14, line: 133, type: !118)
!191 = distinct !DILexicalBlock(scope: !192, file: !14, line: 133, column: 9)
!192 = distinct !DILexicalBlock(scope: !184, file: !14, line: 129, column: 63)
!193 = !DILocation(line: 133, column: 18, scope: !191)
!194 = !DILocation(line: 133, column: 14, scope: !191)
!195 = !DILocation(line: 133, column: 25, scope: !196)
!196 = distinct !DILexicalBlock(scope: !191, file: !14, line: 133, column: 9)
!197 = !DILocation(line: 133, column: 27, scope: !196)
!198 = !DILocation(line: 133, column: 32, scope: !196)
!199 = !DILocation(line: 133, column: 35, scope: !196)
!200 = !DILocation(line: 0, scope: !196)
!201 = !DILocation(line: 133, column: 9, scope: !191)
!202 = !DILocation(line: 134, column: 21, scope: !203)
!203 = distinct !DILexicalBlock(scope: !196, file: !14, line: 133, column: 67)
!204 = !DILocation(line: 134, column: 13, scope: !203)
!205 = !DILocation(line: 135, column: 13, scope: !203)
!206 = !DILocation(line: 136, column: 9, scope: !203)
!207 = !DILocation(line: 133, column: 63, scope: !196)
!208 = !DILocation(line: 133, column: 9, scope: !196)
!209 = distinct !{!209, !201, !210, !148}
!210 = !DILocation(line: 136, column: 9, scope: !191)
!211 = !DILocalVariable(name: "j", scope: !212, file: !14, line: 137, type: !118)
!212 = distinct !DILexicalBlock(scope: !192, file: !14, line: 137, column: 9)
!213 = !DILocation(line: 137, column: 18, scope: !212)
!214 = !DILocation(line: 137, column: 14, scope: !212)
!215 = !DILocation(line: 137, column: 25, scope: !216)
!216 = distinct !DILexicalBlock(scope: !212, file: !14, line: 137, column: 9)
!217 = !DILocation(line: 137, column: 27, scope: !216)
!218 = !DILocation(line: 137, column: 32, scope: !216)
!219 = !DILocation(line: 137, column: 35, scope: !216)
!220 = !DILocation(line: 0, scope: !216)
!221 = !DILocation(line: 137, column: 9, scope: !212)
!222 = !DILocation(line: 138, column: 21, scope: !223)
!223 = distinct !DILexicalBlock(scope: !216, file: !14, line: 137, column: 67)
!224 = !DILocation(line: 138, column: 13, scope: !223)
!225 = !DILocation(line: 139, column: 9, scope: !223)
!226 = !DILocation(line: 137, column: 63, scope: !216)
!227 = !DILocation(line: 137, column: 9, scope: !216)
!228 = distinct !{!228, !221, !229, !148}
!229 = !DILocation(line: 139, column: 9, scope: !212)
!230 = !DILocation(line: 140, column: 5, scope: !192)
!231 = !DILocation(line: 129, column: 59, scope: !184)
!232 = !DILocation(line: 129, column: 5, scope: !184)
!233 = distinct !{!233, !189, !234, !148}
!234 = !DILocation(line: 140, column: 5, scope: !180)
!235 = !DILocation(line: 141, column: 5, scope: !170)
!236 = distinct !DISubprogram(name: "acquire", scope: !35, file: !35, line: 14, type: !237, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !119)
!237 = !DISubroutineType(types: !238)
!238 = !{null, !51}
!239 = !DILocalVariable(name: "tid", arg: 1, scope: !236, file: !35, line: 14, type: !51)
!240 = !DILocation(line: 14, column: 19, scope: !236)
!241 = !DILocation(line: 16, column: 9, scope: !242)
!242 = distinct !DILexicalBlock(scope: !236, file: !35, line: 16, column: 9)
!243 = !DILocation(line: 16, column: 13, scope: !242)
!244 = !DILocation(line: 16, column: 9, scope: !236)
!245 = !DILocalVariable(name: "acquired", scope: !246, file: !35, line: 18, type: !247)
!246 = distinct !DILexicalBlock(scope: !242, file: !35, line: 16, column: 30)
!247 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !7, line: 52, baseType: !248)
!248 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!249 = !DILocation(line: 18, column: 17, scope: !246)
!250 = !DILocation(line: 18, column: 59, scope: !246)
!251 = !DILocation(line: 18, column: 28, scope: !246)
!252 = !DILocation(line: 19, column: 29, scope: !246)
!253 = !DILocation(line: 19, column: 9, scope: !246)
!254 = !DILocation(line: 23, column: 5, scope: !246)
!255 = !DILocation(line: 24, column: 37, scope: !256)
!256 = distinct !DILexicalBlock(scope: !242, file: !35, line: 23, column: 12)
!257 = !DILocation(line: 24, column: 9, scope: !256)
!258 = !DILocation(line: 26, column: 1, scope: !236)
!259 = distinct !DISubprogram(name: "rec_spinlock_tryacquire", scope: !37, file: !37, line: 62, type: !260, scopeLine: 62, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!260 = !DISubroutineType(types: !261)
!261 = !{!247, !262, !51}
!262 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 32)
!263 = !DILocalVariable(name: "l", arg: 1, scope: !259, file: !37, line: 62, type: !262)
!264 = !DILocation(line: 62, column: 1, scope: !259)
!265 = !DILocalVariable(name: "id", arg: 2, scope: !259, file: !37, line: 62, type: !51)
!266 = !DILocalVariable(name: "owner", scope: !259, file: !37, line: 62, type: !51)
!267 = !DILocation(line: 62, column: 1, scope: !268)
!268 = distinct !DILexicalBlock(scope: !269, file: !37, line: 62, column: 1)
!269 = distinct !DILexicalBlock(scope: !259, file: !37, line: 62, column: 1)
!270 = !DILocation(line: 62, column: 1, scope: !269)
!271 = !DILocation(line: 62, column: 1, scope: !272)
!272 = distinct !DILexicalBlock(scope: !259, file: !37, line: 62, column: 1)
!273 = !DILocation(line: 62, column: 1, scope: !274)
!274 = distinct !DILexicalBlock(scope: !272, file: !37, line: 62, column: 1)
!275 = !DILocation(line: 62, column: 1, scope: !276)
!276 = distinct !DILexicalBlock(scope: !259, file: !37, line: 62, column: 1)
!277 = !DILocation(line: 62, column: 1, scope: !278)
!278 = distinct !DILexicalBlock(scope: !276, file: !37, line: 62, column: 1)
!279 = !DILocation(line: 62, column: 1, scope: !280)
!280 = distinct !DILexicalBlock(scope: !259, file: !37, line: 62, column: 1)
!281 = !DILocation(line: 62, column: 1, scope: !282)
!282 = distinct !DILexicalBlock(scope: !280, file: !37, line: 62, column: 1)
!283 = distinct !DISubprogram(name: "verification_assume", scope: !284, file: !284, line: 123, type: !285, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!284 = !DIFile(filename: "libvsync/vatomic/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "7b349c248d8aa7b62da053a39a09a5cc")
!285 = !DISubroutineType(types: !286)
!286 = !{null, !247}
!287 = !DILocalVariable(name: "condition", arg: 1, scope: !283, file: !284, line: 123, type: !247)
!288 = !DILocation(line: 123, column: 29, scope: !283)
!289 = !DILocation(line: 125, column: 5, scope: !283)
!290 = !DILocation(line: 125, column: 5, scope: !291)
!291 = distinct !DILexicalBlock(scope: !283, file: !284, line: 125, column: 5)
!292 = !DILocation(line: 125, column: 5, scope: !293)
!293 = distinct !DILexicalBlock(scope: !291, file: !284, line: 125, column: 5)
!294 = !DILocation(line: 125, column: 5, scope: !295)
!295 = distinct !DILexicalBlock(scope: !293, file: !284, line: 125, column: 5)
!296 = !DILocation(line: 126, column: 1, scope: !283)
!297 = distinct !DISubprogram(name: "rec_spinlock_acquire", scope: !37, file: !37, line: 62, type: !298, scopeLine: 62, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!298 = !DISubroutineType(types: !299)
!299 = !{null, !262, !51}
!300 = !DILocalVariable(name: "l", arg: 1, scope: !297, file: !37, line: 62, type: !262)
!301 = !DILocation(line: 62, column: 1, scope: !297)
!302 = !DILocalVariable(name: "id", arg: 2, scope: !297, file: !37, line: 62, type: !51)
!303 = !DILocation(line: 62, column: 1, scope: !304)
!304 = distinct !DILexicalBlock(scope: !305, file: !37, line: 62, column: 1)
!305 = distinct !DILexicalBlock(scope: !297, file: !37, line: 62, column: 1)
!306 = !DILocation(line: 62, column: 1, scope: !305)
!307 = !DILocation(line: 62, column: 1, scope: !308)
!308 = distinct !DILexicalBlock(scope: !297, file: !37, line: 62, column: 1)
!309 = !DILocation(line: 62, column: 1, scope: !310)
!310 = distinct !DILexicalBlock(scope: !308, file: !37, line: 62, column: 1)
!311 = distinct !DISubprogram(name: "release", scope: !35, file: !35, line: 29, type: !237, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !119)
!312 = !DILocalVariable(name: "tid", arg: 1, scope: !311, file: !35, line: 29, type: !51)
!313 = !DILocation(line: 29, column: 19, scope: !311)
!314 = !DILocation(line: 31, column: 5, scope: !311)
!315 = !DILocation(line: 31, column: 5, scope: !316)
!316 = distinct !DILexicalBlock(scope: !311, file: !35, line: 31, column: 5)
!317 = !DILocation(line: 31, column: 5, scope: !318)
!318 = distinct !DILexicalBlock(scope: !316, file: !35, line: 31, column: 5)
!319 = !DILocation(line: 31, column: 5, scope: !320)
!320 = distinct !DILexicalBlock(scope: !318, file: !35, line: 31, column: 5)
!321 = !DILocation(line: 32, column: 5, scope: !311)
!322 = !DILocation(line: 33, column: 1, scope: !311)
!323 = distinct !DISubprogram(name: "rec_spinlock_release", scope: !37, file: !37, line: 62, type: !324, scopeLine: 62, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!324 = !DISubroutineType(types: !325)
!325 = !{null, !262}
!326 = !DILocalVariable(name: "l", arg: 1, scope: !323, file: !37, line: 62, type: !262)
!327 = !DILocation(line: 62, column: 1, scope: !323)
!328 = !DILocation(line: 62, column: 1, scope: !329)
!329 = distinct !DILexicalBlock(scope: !323, file: !37, line: 62, column: 1)
!330 = !DILocation(line: 62, column: 1, scope: !331)
!331 = distinct !DILexicalBlock(scope: !329, file: !37, line: 62, column: 1)
!332 = !DILocation(line: 62, column: 1, scope: !333)
!333 = distinct !DILexicalBlock(scope: !329, file: !37, line: 62, column: 1)
!334 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !335, file: !335, line: 111, type: !336, scopeLine: 112, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!335 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm32_v7.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "8ee951cf1b7ef2fdbe0e98d85192720a")
!336 = !DISubroutineType(types: !337)
!337 = !{!51, !338}
!338 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !339, size: 32)
!339 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !46)
!340 = !DILocalVariable(name: "a", arg: 1, scope: !334, file: !335, line: 111, type: !338)
!341 = !DILocation(line: 111, column: 39, scope: !334)
!342 = !DILocalVariable(name: "val", scope: !334, file: !335, line: 113, type: !51)
!343 = !DILocation(line: 113, column: 15, scope: !334)
!344 = !DILocation(line: 118, column: 19, scope: !334)
!345 = !DILocation(line: 118, column: 22, scope: !334)
!346 = !DILocation(line: 114, column: 5, scope: !334)
!347 = !{i64 392701, i64 392730}
!348 = !DILocation(line: 120, column: 12, scope: !334)
!349 = !DILocation(line: 120, column: 5, scope: !334)
!350 = distinct !DISubprogram(name: "caslock_tryacquire", scope: !42, file: !42, line: 59, type: !351, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!351 = !DISubroutineType(types: !352)
!352 = !{!247, !353}
!353 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !41, size: 32)
!354 = !DILocalVariable(name: "l", arg: 1, scope: !350, file: !42, line: 59, type: !353)
!355 = !DILocation(line: 59, column: 31, scope: !350)
!356 = !DILocation(line: 61, column: 35, scope: !350)
!357 = !DILocation(line: 61, column: 38, scope: !350)
!358 = !DILocation(line: 61, column: 12, scope: !350)
!359 = !DILocation(line: 61, column: 50, scope: !350)
!360 = !DILocation(line: 61, column: 5, scope: !350)
!361 = distinct !DISubprogram(name: "vatomic32_write_rlx", scope: !335, file: !335, line: 271, type: !362, scopeLine: 272, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!362 = !DISubroutineType(types: !363)
!363 = !{null, !364, !51}
!364 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 32)
!365 = !DILocalVariable(name: "a", arg: 1, scope: !361, file: !335, line: 271, type: !364)
!366 = !DILocation(line: 271, column: 34, scope: !361)
!367 = !DILocalVariable(name: "v", arg: 2, scope: !361, file: !335, line: 271, type: !51)
!368 = !DILocation(line: 271, column: 47, scope: !361)
!369 = !DILocation(line: 278, column: 19, scope: !361)
!370 = !DILocation(line: 278, column: 31, scope: !361)
!371 = !DILocation(line: 278, column: 34, scope: !361)
!372 = !DILocation(line: 273, column: 5, scope: !361)
!373 = !{i64 397030, i64 397045, i64 397072}
!374 = !DILocation(line: 280, column: 1, scope: !361)
!375 = distinct !DISubprogram(name: "vatomic32_cmpxchg_acq", scope: !335, file: !335, line: 723, type: !376, scopeLine: 724, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!376 = !DISubroutineType(types: !377)
!377 = !{!51, !364, !51, !51}
!378 = !DILocalVariable(name: "a", arg: 1, scope: !375, file: !335, line: 723, type: !364)
!379 = !DILocation(line: 723, column: 36, scope: !375)
!380 = !DILocalVariable(name: "e", arg: 2, scope: !375, file: !335, line: 723, type: !51)
!381 = !DILocation(line: 723, column: 49, scope: !375)
!382 = !DILocalVariable(name: "v", arg: 3, scope: !375, file: !335, line: 723, type: !51)
!383 = !DILocation(line: 723, column: 62, scope: !375)
!384 = !DILocalVariable(name: "old", scope: !375, file: !335, line: 725, type: !51)
!385 = !DILocation(line: 725, column: 15, scope: !375)
!386 = !DILocalVariable(name: "tmp", scope: !375, file: !335, line: 726, type: !51)
!387 = !DILocation(line: 726, column: 15, scope: !375)
!388 = !DILocation(line: 739, column: 22, scope: !375)
!389 = !DILocation(line: 739, column: 37, scope: !375)
!390 = !DILocation(line: 739, column: 49, scope: !375)
!391 = !DILocation(line: 739, column: 52, scope: !375)
!392 = !DILocation(line: 727, column: 5, scope: !375)
!393 = !{i64 409996, i64 410011, i64 410026, i64 410058, i64 410091, i64 410110, i64 410150, i64 410178, i64 410197, i64 410212}
!394 = !DILocation(line: 741, column: 12, scope: !375)
!395 = !DILocation(line: 741, column: 5, scope: !375)
!396 = distinct !DISubprogram(name: "caslock_acquire", scope: !42, file: !42, line: 47, type: !397, scopeLine: 48, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!397 = !DISubroutineType(types: !398)
!398 = !{null, !353}
!399 = !DILocalVariable(name: "l", arg: 1, scope: !396, file: !42, line: 47, type: !353)
!400 = !DILocation(line: 47, column: 28, scope: !396)
!401 = !DILocation(line: 49, column: 33, scope: !396)
!402 = !DILocation(line: 49, column: 36, scope: !396)
!403 = !DILocation(line: 49, column: 5, scope: !396)
!404 = !DILocation(line: 50, column: 1, scope: !396)
!405 = distinct !DISubprogram(name: "vatomic32_await_eq_set_acq", scope: !406, file: !406, line: 7304, type: !376, scopeLine: 7305, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!406 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!407 = !DILocalVariable(name: "a", arg: 1, scope: !405, file: !406, line: 7304, type: !364)
!408 = !DILocation(line: 7304, column: 41, scope: !405)
!409 = !DILocalVariable(name: "c", arg: 2, scope: !405, file: !406, line: 7304, type: !51)
!410 = !DILocation(line: 7304, column: 54, scope: !405)
!411 = !DILocalVariable(name: "v", arg: 3, scope: !405, file: !406, line: 7304, type: !51)
!412 = !DILocation(line: 7304, column: 67, scope: !405)
!413 = !DILocation(line: 7306, column: 5, scope: !405)
!414 = !DILocation(line: 7307, column: 38, scope: !415)
!415 = distinct !DILexicalBlock(scope: !405, file: !406, line: 7306, column: 8)
!416 = !DILocation(line: 7307, column: 41, scope: !415)
!417 = !DILocation(line: 7307, column: 15, scope: !415)
!418 = !DILocation(line: 7308, column: 5, scope: !415)
!419 = !DILocation(line: 7308, column: 36, scope: !405)
!420 = !DILocation(line: 7308, column: 39, scope: !405)
!421 = !DILocation(line: 7308, column: 42, scope: !405)
!422 = !DILocation(line: 7308, column: 14, scope: !405)
!423 = !DILocation(line: 7308, column: 48, scope: !405)
!424 = !DILocation(line: 7308, column: 45, scope: !405)
!425 = distinct !{!425, !413, !426, !148}
!426 = !DILocation(line: 7308, column: 49, scope: !405)
!427 = !DILocation(line: 7309, column: 12, scope: !405)
!428 = !DILocation(line: 7309, column: 5, scope: !405)
!429 = distinct !DISubprogram(name: "vatomic32_await_eq_rlx", scope: !406, file: !406, line: 4407, type: !430, scopeLine: 4408, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!430 = !DISubroutineType(types: !431)
!431 = !{!51, !338, !51}
!432 = !DILocalVariable(name: "a", arg: 1, scope: !429, file: !406, line: 4407, type: !338)
!433 = !DILocation(line: 4407, column: 43, scope: !429)
!434 = !DILocalVariable(name: "c", arg: 2, scope: !429, file: !406, line: 4407, type: !51)
!435 = !DILocation(line: 4407, column: 56, scope: !429)
!436 = !DILocalVariable(name: "ret", scope: !429, file: !406, line: 4409, type: !51)
!437 = !DILocation(line: 4409, column: 15, scope: !429)
!438 = !DILocation(line: 4409, column: 21, scope: !429)
!439 = !DILocalVariable(name: "o", scope: !429, file: !406, line: 4410, type: !51)
!440 = !DILocation(line: 4410, column: 15, scope: !429)
!441 = !DILocation(line: 4411, column: 5, scope: !429)
!442 = !DILocation(line: 4412, column: 9, scope: !443)
!443 = distinct !DILexicalBlock(scope: !429, file: !406, line: 4411, column: 52)
!444 = !{i64 2148170753}
!445 = !DILocation(line: 4413, column: 15, scope: !443)
!446 = !DILocation(line: 4413, column: 13, scope: !443)
!447 = distinct !{!447, !441, !448, !148}
!448 = !DILocation(line: 4414, column: 5, scope: !429)
!449 = !DILocation(line: 4415, column: 12, scope: !429)
!450 = !DILocation(line: 4415, column: 5, scope: !429)
!451 = distinct !DISubprogram(name: "caslock_release", scope: !42, file: !42, line: 69, type: !397, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!452 = !DILocalVariable(name: "l", arg: 1, scope: !451, file: !42, line: 69, type: !353)
!453 = !DILocation(line: 69, column: 28, scope: !451)
!454 = !DILocation(line: 71, column: 26, scope: !451)
!455 = !DILocation(line: 71, column: 29, scope: !451)
!456 = !DILocation(line: 71, column: 5, scope: !451)
!457 = !DILocation(line: 72, column: 1, scope: !451)
!458 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !335, file: !335, line: 254, type: !362, scopeLine: 255, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !119)
!459 = !DILocalVariable(name: "a", arg: 1, scope: !458, file: !335, line: 254, type: !364)
!460 = !DILocation(line: 254, column: 34, scope: !458)
!461 = !DILocalVariable(name: "v", arg: 2, scope: !458, file: !335, line: 254, type: !51)
!462 = !DILocation(line: 254, column: 47, scope: !458)
!463 = !DILocation(line: 261, column: 19, scope: !458)
!464 = !DILocation(line: 261, column: 31, scope: !458)
!465 = !DILocation(line: 261, column: 34, scope: !458)
!466 = !DILocation(line: 256, column: 5, scope: !458)
!467 = !{i64 396555, i64 396577, i64 396604}
!468 = !DILocation(line: 263, column: 1, scope: !458)
