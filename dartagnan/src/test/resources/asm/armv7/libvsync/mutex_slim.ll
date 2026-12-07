; ModuleID = '/opt/libvsync/verify/thread/mutex_slim.c'
source_filename = "/opt/libvsync/verify/thread/mutex_slim.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.vatomic32_s = type { i32 }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !48
@.str = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !17
@.str.1 = private unnamed_addr constant [46 x i8] c"/opt/libvsync/include/test/boilerplate/lock.h\00", align 1, !dbg !24
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !29
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (2 + 0 + 0)\00", align 1, !dbg !33
@lock = dso_local global %struct.vatomic32_s zeroinitializer, align 4, !dbg !38
@signal = internal global %struct.vatomic32_s zeroinitializer, align 4, !dbg !50

; Function Attrs: noinline nounwind optnone
define dso_local void @init() #0 !dbg !61 {
  ret void, !dbg !64
}

; Function Attrs: noinline nounwind optnone
define dso_local void @post() #0 !dbg !65 {
  ret void, !dbg !66
}

; Function Attrs: noinline nounwind optnone
define dso_local void @fini() #0 !dbg !67 {
  ret void, !dbg !68
}

; Function Attrs: noinline nounwind optnone
define dso_local void @cs() #0 !dbg !69 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !70
  %2 = add i32 %1, 1, !dbg !70
  store i32 %2, ptr @g_cs_x, align 4, !dbg !70
  %3 = load i32, ptr @g_cs_y, align 4, !dbg !71
  %4 = add i32 %3, 1, !dbg !71
  store i32 %4, ptr @g_cs_y, align 4, !dbg !71
  ret void, !dbg !72
}

; Function Attrs: noinline nounwind optnone
define dso_local void @check() #0 !dbg !73 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !74
  %2 = load i32, ptr @g_cs_y, align 4, !dbg !74
  %3 = icmp eq i32 %1, %2, !dbg !74
  br i1 %3, label %4, label %5, !dbg !77

4:                                                ; preds = %0
  br label %6, !dbg !77

5:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 100, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !74
  unreachable, !dbg !74

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !78
  %8 = icmp eq i32 %7, 2, !dbg !78
  br i1 %8, label %9, label %10, !dbg !81

9:                                                ; preds = %6
  br label %11, !dbg !81

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 101, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !78
  unreachable, !dbg !78

11:                                               ; preds = %9
  ret void, !dbg !82
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !83 {
  %1 = alloca i32, align 4
  %2 = alloca [2 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !88, !DIExpression(), !95)
  call void @init(), !dbg !96
  call void @verification_loop_bound(i32 noundef 3), !dbg !97
    #dbg_declare(ptr %3, !98, !DIExpression(), !100)
  store i32 0, ptr %3, align 4, !dbg !100
  br label %5, !dbg !101

5:                                                ; preds = %14, %0
  %6 = load i32, ptr %3, align 4, !dbg !102
  %7 = icmp ult i32 %6, 2, !dbg !104
  br i1 %7, label %8, label %17, !dbg !105

8:                                                ; preds = %5
  %9 = load i32, ptr %3, align 4, !dbg !106
  %10 = getelementptr inbounds [2 x i32], ptr %2, i32 0, i32 %9, !dbg !108
  %11 = load i32, ptr %3, align 4, !dbg !109
  %12 = inttoptr i32 %11 to ptr, !dbg !110
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #5, !dbg !111
  br label %14, !dbg !112

14:                                               ; preds = %8
  %15 = load i32, ptr %3, align 4, !dbg !113
  %16 = add i32 %15, 1, !dbg !113
  store i32 %16, ptr %3, align 4, !dbg !113
  br label %5, !dbg !114, !llvm.loop !115

17:                                               ; preds = %5
  call void @post(), !dbg !118
  call void @verification_loop_bound(i32 noundef 3), !dbg !119
    #dbg_declare(ptr %4, !120, !DIExpression(), !122)
  store i32 0, ptr %4, align 4, !dbg !122
  br label %18, !dbg !123

18:                                               ; preds = %26, %17
  %19 = load i32, ptr %4, align 4, !dbg !124
  %20 = icmp ult i32 %19, 2, !dbg !126
  br i1 %20, label %21, label %29, !dbg !127

21:                                               ; preds = %18
  %22 = load i32, ptr %4, align 4, !dbg !128
  %23 = getelementptr inbounds [2 x i32], ptr %2, i32 0, i32 %22, !dbg !130
  %24 = load i32, ptr %23, align 4, !dbg !130
  %25 = call i32 @pthread_join(i32 noundef %24, ptr noundef null), !dbg !131
  br label %26, !dbg !132

26:                                               ; preds = %21
  %27 = load i32, ptr %4, align 4, !dbg !133
  %28 = add i32 %27, 1, !dbg !133
  store i32 %28, ptr %4, align 4, !dbg !133
  br label %18, !dbg !134, !llvm.loop !135

29:                                               ; preds = %18
  call void @check(), !dbg !137
  call void @fini(), !dbg !138
  ret i32 0, !dbg !139
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_loop_bound(i32 noundef %0) #0 !dbg !140 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !144, !DIExpression(), !145)
  %3 = load i32, ptr %2, align 4, !dbg !146
  call void @__VERIFIER_loop_bound(i32 noundef %3), !dbg !147
  ret void, !dbg !148
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define internal ptr @run(ptr noundef %0) #0 !dbg !149 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !152, !DIExpression(), !153)
    #dbg_declare(ptr %3, !154, !DIExpression(), !155)
  %7 = load ptr, ptr %2, align 4, !dbg !156
  %8 = ptrtoint ptr %7 to i32, !dbg !157
  store i32 %8, ptr %3, align 4, !dbg !155
  call void @verification_loop_bound(i32 noundef 2), !dbg !158
    #dbg_declare(ptr %4, !159, !DIExpression(), !161)
  store i32 0, ptr %4, align 4, !dbg !161
  br label %9, !dbg !162

9:                                                ; preds = %64, %1
  %10 = load i32, ptr %4, align 4, !dbg !163
  %11 = icmp eq i32 %10, 0, !dbg !165
  br i1 %11, label %21, label %12, !dbg !166

12:                                               ; preds = %9
  %13 = load i32, ptr %4, align 4, !dbg !167
  %14 = icmp eq i32 %13, 1, !dbg !167
  br i1 %14, label %15, label %19, !dbg !167

15:                                               ; preds = %12
  %16 = load i32, ptr %3, align 4, !dbg !167
  %17 = add i32 %16, 1, !dbg !167
  %18 = icmp ult i32 %17, 1, !dbg !167
  br label %19

19:                                               ; preds = %15, %12
  %20 = phi i1 [ false, %12 ], [ %18, %15 ], !dbg !168
  br label %21, !dbg !166

21:                                               ; preds = %19, %9
  %22 = phi i1 [ true, %9 ], [ %20, %19 ]
  br i1 %22, label %23, label %67, !dbg !169

23:                                               ; preds = %21
  call void @verification_loop_bound(i32 noundef 2), !dbg !170
    #dbg_declare(ptr %5, !172, !DIExpression(), !174)
  store i32 0, ptr %5, align 4, !dbg !174
  br label %24, !dbg !175

24:                                               ; preds = %40, %23
  %25 = load i32, ptr %5, align 4, !dbg !176
  %26 = icmp eq i32 %25, 0, !dbg !178
  br i1 %26, label %36, label %27, !dbg !179

27:                                               ; preds = %24
  %28 = load i32, ptr %5, align 4, !dbg !180
  %29 = icmp eq i32 %28, 1, !dbg !180
  br i1 %29, label %30, label %34, !dbg !180

30:                                               ; preds = %27
  %31 = load i32, ptr %3, align 4, !dbg !180
  %32 = add i32 %31, 1, !dbg !180
  %33 = icmp ult i32 %32, 1, !dbg !180
  br label %34

34:                                               ; preds = %30, %27
  %35 = phi i1 [ false, %27 ], [ %33, %30 ], !dbg !181
  br label %36, !dbg !179

36:                                               ; preds = %34, %24
  %37 = phi i1 [ true, %24 ], [ %35, %34 ]
  br i1 %37, label %38, label %43, !dbg !182

38:                                               ; preds = %36
  %39 = load i32, ptr %3, align 4, !dbg !183
  call void @acquire(i32 noundef %39), !dbg !185
  call void @cs(), !dbg !186
  br label %40, !dbg !187

40:                                               ; preds = %38
  %41 = load i32, ptr %5, align 4, !dbg !188
  %42 = add nsw i32 %41, 1, !dbg !188
  store i32 %42, ptr %5, align 4, !dbg !188
  br label %24, !dbg !189, !llvm.loop !190

43:                                               ; preds = %36
  call void @verification_loop_bound(i32 noundef 2), !dbg !192
    #dbg_declare(ptr %6, !193, !DIExpression(), !195)
  store i32 0, ptr %6, align 4, !dbg !195
  br label %44, !dbg !196

44:                                               ; preds = %60, %43
  %45 = load i32, ptr %6, align 4, !dbg !197
  %46 = icmp eq i32 %45, 0, !dbg !199
  br i1 %46, label %56, label %47, !dbg !200

47:                                               ; preds = %44
  %48 = load i32, ptr %6, align 4, !dbg !201
  %49 = icmp eq i32 %48, 1, !dbg !201
  br i1 %49, label %50, label %54, !dbg !201

50:                                               ; preds = %47
  %51 = load i32, ptr %3, align 4, !dbg !201
  %52 = add i32 %51, 1, !dbg !201
  %53 = icmp ult i32 %52, 1, !dbg !201
  br label %54

54:                                               ; preds = %50, %47
  %55 = phi i1 [ false, %47 ], [ %53, %50 ], !dbg !202
  br label %56, !dbg !200

56:                                               ; preds = %54, %44
  %57 = phi i1 [ true, %44 ], [ %55, %54 ]
  br i1 %57, label %58, label %63, !dbg !203

58:                                               ; preds = %56
  %59 = load i32, ptr %3, align 4, !dbg !204
  call void @release(i32 noundef %59), !dbg !206
  br label %60, !dbg !207

60:                                               ; preds = %58
  %61 = load i32, ptr %6, align 4, !dbg !208
  %62 = add nsw i32 %61, 1, !dbg !208
  store i32 %62, ptr %6, align 4, !dbg !208
  br label %44, !dbg !209, !llvm.loop !210

63:                                               ; preds = %56
  br label %64, !dbg !212

64:                                               ; preds = %63
  %65 = load i32, ptr %4, align 4, !dbg !213
  %66 = add nsw i32 %65, 1, !dbg !213
  store i32 %66, ptr %4, align 4, !dbg !213
  br label %9, !dbg !214, !llvm.loop !215

67:                                               ; preds = %21
  ret ptr null, !dbg !217
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define dso_local void @acquire(i32 noundef %0) #0 !dbg !218 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !219, !DIExpression(), !220)
  br label %3, !dbg !221

3:                                                ; preds = %1
  br label %4, !dbg !222

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !224
  br label %6, !dbg !224

6:                                                ; preds = %4
  br label %7, !dbg !226

7:                                                ; preds = %6
  br label %8, !dbg !224

8:                                                ; preds = %7
  br label %9, !dbg !222

9:                                                ; preds = %8
  call void @vmutex_acquire(ptr noundef @lock), !dbg !228
  ret void, !dbg !229
}

; Function Attrs: noinline nounwind optnone
define internal void @vmutex_acquire(ptr noundef %0) #0 !dbg !230 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !234, !DIExpression(), !235)
  %3 = load ptr, ptr %2, align 4, !dbg !236
  %4 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %3, i32 noundef 0, i32 noundef 1), !dbg !238
  %5 = icmp eq i32 %4, 0, !dbg !239
  br i1 %5, label %6, label %7, !dbg !240

6:                                                ; preds = %1
  br label %14, !dbg !241

7:                                                ; preds = %1
  br label %8, !dbg !243

8:                                                ; preds = %12, %7
  %9 = load ptr, ptr %2, align 4, !dbg !244
  %10 = call i32 @vatomic32_xchg_acq(ptr noundef %9, i32 noundef 2), !dbg !245
  %11 = icmp ne i32 %10, 0, !dbg !246
  br i1 %11, label %12, label %14, !dbg !243

12:                                               ; preds = %8
  %13 = load ptr, ptr %2, align 4, !dbg !247
  call void @vfutex_wait(ptr noundef %13, i32 noundef 2), !dbg !249
  br label %8, !dbg !243, !llvm.loop !250

14:                                               ; preds = %6, %8
  ret void, !dbg !252
}

; Function Attrs: noinline nounwind optnone
define dso_local void @release(i32 noundef %0) #0 !dbg !253 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !254, !DIExpression(), !255)
  br label %3, !dbg !256

3:                                                ; preds = %1
  br label %4, !dbg !257

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !259
  br label %6, !dbg !259

6:                                                ; preds = %4
  br label %7, !dbg !261

7:                                                ; preds = %6
  br label %8, !dbg !259

8:                                                ; preds = %7
  br label %9, !dbg !257

9:                                                ; preds = %8
  call void @vmutex_release(ptr noundef @lock), !dbg !263
  ret void, !dbg !264
}

; Function Attrs: noinline nounwind optnone
define internal void @vmutex_release(ptr noundef %0) #0 !dbg !265 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !266, !DIExpression(), !267)
  %3 = load ptr, ptr %2, align 4, !dbg !268
  %4 = call i32 @vatomic32_xchg_rel(ptr noundef %3, i32 noundef 0), !dbg !270
  %5 = icmp eq i32 %4, 1, !dbg !271
  br i1 %5, label %6, label %7, !dbg !272

6:                                                ; preds = %1
  br label %9, !dbg !273

7:                                                ; preds = %1
  %8 = load ptr, ptr %2, align 4, !dbg !275
  call void @vfutex_wake(ptr noundef %8, i32 noundef 1), !dbg !276
  br label %9, !dbg !277

9:                                                ; preds = %7, %6
  ret void, !dbg !277
}

declare void @__VERIFIER_loop_bound(i32 noundef) #3

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_cmpxchg_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !278 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !283, !DIExpression(), !284)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !285, !DIExpression(), !286)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !287, !DIExpression(), !288)
    #dbg_declare(ptr %7, !289, !DIExpression(), !290)
  %10 = load i32, ptr %5, align 4, !dbg !291
  store i32 %10, ptr %7, align 4, !dbg !290
  call void asm sideeffect "", "~{memory}"() #5, !dbg !292, !srcloc !293
  %11 = load ptr, ptr %4, align 4, !dbg !294
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !295
  %13 = load i32, ptr %6, align 4, !dbg !296
  store i32 %13, ptr %8, align 4, !dbg !297
  %14 = load i32, ptr %7, align 4, !dbg !297
  %15 = load i32, ptr %8, align 4, !dbg !297
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 acquire acquire, align 4, !dbg !297
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !297
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !297
  br i1 %18, label %20, label %19, !dbg !297

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !297
  br label %20, !dbg !297

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !297
  store i8 %21, ptr %9, align 1, !dbg !297
  %22 = load i8, ptr %9, align 1, !dbg !297
  %23 = trunc i8 %22 to i1, !dbg !297
  call void asm sideeffect "", "~{memory}"() #5, !dbg !298, !srcloc !299
  %24 = load i32, ptr %7, align 4, !dbg !300
  ret i32 %24, !dbg !301
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_xchg_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !302 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !305, !DIExpression(), !306)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !307, !DIExpression(), !308)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !309, !srcloc !310
    #dbg_declare(ptr %5, !311, !DIExpression(), !312)
  %8 = load ptr, ptr %3, align 4, !dbg !313
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !314
  %10 = load i32, ptr %4, align 4, !dbg !315
  store i32 %10, ptr %6, align 4, !dbg !316
  %11 = load i32, ptr %6, align 4, !dbg !316
  %12 = atomicrmw xchg ptr %9, i32 %11 acquire, align 4, !dbg !316
  store i32 %12, ptr %7, align 4, !dbg !316
  %13 = load i32, ptr %7, align 4, !dbg !316
  store i32 %13, ptr %5, align 4, !dbg !312
  call void asm sideeffect "", "~{memory}"() #5, !dbg !317, !srcloc !318
  %14 = load i32, ptr %5, align 4, !dbg !319
  ret i32 %14, !dbg !320
}

; Function Attrs: noinline nounwind optnone
define internal void @vfutex_wait(ptr noundef %0, i32 noundef %1) #0 !dbg !321 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !324, !DIExpression(), !325)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !326, !DIExpression(), !327)
    #dbg_declare(ptr %5, !328, !DIExpression(), !329)
  %6 = call i32 @vatomic32_read_acq(ptr noundef @signal), !dbg !330
  store i32 %6, ptr %5, align 4, !dbg !329
  %7 = load ptr, ptr %3, align 4, !dbg !331
  %8 = call i32 @vatomic32_read_rlx(ptr noundef %7), !dbg !333
  %9 = load i32, ptr %4, align 4, !dbg !334
  %10 = icmp ne i32 %8, %9, !dbg !335
  br i1 %10, label %11, label %12, !dbg !336

11:                                               ; preds = %2
  br label %15, !dbg !337

12:                                               ; preds = %2
  %13 = load i32, ptr %5, align 4, !dbg !338
  %14 = call i32 @vatomic32_await_neq_rlx(ptr noundef @signal, i32 noundef %13), !dbg !339
  br label %15, !dbg !340

15:                                               ; preds = %12, %11
  ret void, !dbg !340
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !341 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !344, !DIExpression(), !345)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !346, !srcloc !347
    #dbg_declare(ptr %3, !348, !DIExpression(), !349)
  %5 = load ptr, ptr %2, align 4, !dbg !350
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !351
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !352
  store i32 %7, ptr %4, align 4, !dbg !352
  %8 = load i32, ptr %4, align 4, !dbg !352
  store i32 %8, ptr %3, align 4, !dbg !349
  call void asm sideeffect "", "~{memory}"() #5, !dbg !353, !srcloc !354
  %9 = load i32, ptr %3, align 4, !dbg !355
  ret i32 %9, !dbg !356
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !357 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !358, !DIExpression(), !359)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !360, !srcloc !361
    #dbg_declare(ptr %3, !362, !DIExpression(), !363)
  %5 = load ptr, ptr %2, align 4, !dbg !364
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !365
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !366
  store i32 %7, ptr %4, align 4, !dbg !366
  %8 = load i32, ptr %4, align 4, !dbg !366
  store i32 %8, ptr %3, align 4, !dbg !363
  call void asm sideeffect "", "~{memory}"() #5, !dbg !367, !srcloc !368
  %9 = load i32, ptr %3, align 4, !dbg !369
  ret i32 %9, !dbg !370
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_neq_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !371 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !373, !DIExpression(), !374)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !375, !DIExpression(), !376)
    #dbg_declare(ptr %5, !377, !DIExpression(), !378)
  store i32 0, ptr %5, align 4, !dbg !378
  call void @verification_loop_begin(), !dbg !379
  br label %6, !dbg !379

6:                                                ; preds = %20, %2
  call void @verification_spin_start(), !dbg !381
  %7 = load ptr, ptr %3, align 4, !dbg !381
  %8 = call i32 @vatomic32_read_rlx(ptr noundef %7), !dbg !381
  store i32 %8, ptr %5, align 4, !dbg !381
  %9 = load i32, ptr %5, align 4, !dbg !381
  %10 = load i32, ptr %4, align 4, !dbg !381
  %11 = icmp eq i32 %9, %10, !dbg !381
  br i1 %11, label %12, label %13, !dbg !381

12:                                               ; preds = %6
  br label %14, !dbg !381

13:                                               ; preds = %6
  call void @verification_spin_end(i32 noundef 1), !dbg !381
  br label %14, !dbg !381

14:                                               ; preds = %13, %12
  %15 = phi i32 [ 1, %12 ], [ 0, %13 ], !dbg !381
  %16 = icmp ne i32 %15, 0, !dbg !379
  br i1 %16, label %17, label %21, !dbg !379

17:                                               ; preds = %14
  br label %18, !dbg !383

18:                                               ; preds = %17
  br label %19, !dbg !385

19:                                               ; preds = %18
  br label %20, !dbg !387

20:                                               ; preds = %19
  call void @verification_spin_end(i32 noundef 0), !dbg !381
  br label %6, !dbg !381, !llvm.loop !388

21:                                               ; preds = %14
  %22 = load i32, ptr %5, align 4, !dbg !390
  ret i32 %22, !dbg !391
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_loop_begin() #0 !dbg !392 {
  ret void, !dbg !393
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_start() #0 !dbg !394 {
  ret void, !dbg !395
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_end(i32 noundef %0) #0 !dbg !396 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !399, !DIExpression(), !400)
  ret void, !dbg !401
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_xchg_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !402 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !403, !DIExpression(), !404)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !405, !DIExpression(), !406)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !407, !srcloc !408
    #dbg_declare(ptr %5, !409, !DIExpression(), !410)
  %8 = load ptr, ptr %3, align 4, !dbg !411
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !412
  %10 = load i32, ptr %4, align 4, !dbg !413
  store i32 %10, ptr %6, align 4, !dbg !414
  %11 = load i32, ptr %6, align 4, !dbg !414
  %12 = atomicrmw xchg ptr %9, i32 %11 release, align 4, !dbg !414
  store i32 %12, ptr %7, align 4, !dbg !414
  %13 = load i32, ptr %7, align 4, !dbg !414
  store i32 %13, ptr %5, align 4, !dbg !410
  call void asm sideeffect "", "~{memory}"() #5, !dbg !415, !srcloc !416
  %14 = load i32, ptr %5, align 4, !dbg !417
  ret i32 %14, !dbg !418
}

; Function Attrs: noinline nounwind optnone
define internal void @vfutex_wake(ptr noundef %0, i32 noundef %1) #0 !dbg !419 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !420, !DIExpression(), !421)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !422, !DIExpression(), !423)
  call void @vatomic32_inc_rel(ptr noundef @signal), !dbg !424
  ret void, !dbg !425
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_inc_rel(ptr noundef %0) #0 !dbg !426 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !429, !DIExpression(), !430)
  %3 = load ptr, ptr %2, align 4, !dbg !431
  %4 = call i32 @vatomic32_get_inc_rel(ptr noundef %3), !dbg !432
  ret void, !dbg !433
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_inc_rel(ptr noundef %0) #0 !dbg !434 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !435, !DIExpression(), !436)
  %3 = load ptr, ptr %2, align 4, !dbg !437
  %4 = call i32 @vatomic32_get_add_rel(ptr noundef %3, i32 noundef 1), !dbg !438
  ret i32 %4, !dbg !439
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_add_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !440 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !441, !DIExpression(), !442)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !443, !DIExpression(), !444)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !445, !srcloc !446
    #dbg_declare(ptr %5, !447, !DIExpression(), !448)
  %8 = load ptr, ptr %3, align 4, !dbg !449
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !450
  %10 = load i32, ptr %4, align 4, !dbg !451
  store i32 %10, ptr %6, align 4, !dbg !452
  %11 = load i32, ptr %6, align 4, !dbg !452
  %12 = atomicrmw add ptr %9, i32 %11 release, align 4, !dbg !452
  store i32 %12, ptr %7, align 4, !dbg !452
  %13 = load i32, ptr %7, align 4, !dbg !452
  store i32 %13, ptr %5, align 4, !dbg !448
  call void asm sideeffect "", "~{memory}"() #5, !dbg !453, !srcloc !454
  %14 = load i32, ptr %5, align 4, !dbg !455
  ret i32 %14, !dbg !456
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!53, !54, !55, !56, !57, !58, !59}
!llvm.ident = !{!60}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !19, line: 88, type: !11, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !16, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/verify/thread/mutex_slim.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "963951ff69d7d8cad314a68bef47a4cb")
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
!16 = !{!17, !24, !29, !33, !38, !0, !48, !50}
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
!39 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !40, line: 15, type: !41, isLocal: false, isDefinition: true)
!40 = !DIFile(filename: "libvsync/verify/thread/mutex_slim.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "963951ff69d7d8cad314a68bef47a4cb")
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "vmutex_t", file: !42, line: 23, baseType: !43)
!42 = !DIFile(filename: "libvsync/include/vsync/thread/mutex/slim.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "6c9579bda9e14a9c9e9210031ae5f6ec")
!43 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !44, line: 35, baseType: !45)
!44 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!45 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !44, line: 33, size: 32, align: 32, elements: !46)
!46 = !{!47}
!47 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !45, file: !44, line: 34, baseType: !11, size: 32)
!48 = !DIGlobalVariableExpression(var: !49, expr: !DIExpression())
!49 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !19, line: 89, type: !11, isLocal: true, isDefinition: true)
!50 = !DIGlobalVariableExpression(var: !51, expr: !DIExpression())
!51 = distinct !DIGlobalVariable(name: "signal", scope: !2, file: !52, line: 22, type: !43, isLocal: true, isDefinition: true)
!52 = !DIFile(filename: "libvsync/include/vsync/thread/internal/futex.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "9c9107207a10dd4ce4ed05f08835e0d8")
!53 = !{i32 7, !"Dwarf Version", i32 5}
!54 = !{i32 2, !"Debug Info Version", i32 3}
!55 = !{i32 1, !"wchar_size", i32 4}
!56 = !{i32 1, !"min_enum_size", i32 4}
!57 = !{i32 8, !"PIC Level", i32 2}
!58 = !{i32 7, !"PIE Level", i32 2}
!59 = !{i32 7, !"frame-pointer", i32 2}
!60 = !{!"Debian clang version 19.1.7 (3+b1)"}
!61 = distinct !DISubprogram(name: "init", scope: !19, file: !19, line: 56, type: !62, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!62 = !DISubroutineType(types: !63)
!63 = !{null}
!64 = !DILocation(line: 58, column: 1, scope: !61)
!65 = distinct !DISubprogram(name: "post", scope: !19, file: !19, line: 65, type: !62, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!66 = !DILocation(line: 67, column: 1, scope: !65)
!67 = distinct !DISubprogram(name: "fini", scope: !19, file: !19, line: 74, type: !62, scopeLine: 75, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!68 = !DILocation(line: 76, column: 1, scope: !67)
!69 = distinct !DISubprogram(name: "cs", scope: !19, file: !19, line: 92, type: !62, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!70 = !DILocation(line: 94, column: 11, scope: !69)
!71 = !DILocation(line: 95, column: 11, scope: !69)
!72 = !DILocation(line: 96, column: 1, scope: !69)
!73 = distinct !DISubprogram(name: "check", scope: !19, file: !19, line: 98, type: !62, scopeLine: 99, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!74 = !DILocation(line: 100, column: 5, scope: !75)
!75 = distinct !DILexicalBlock(scope: !76, file: !19, line: 100, column: 5)
!76 = distinct !DILexicalBlock(scope: !73, file: !19, line: 100, column: 5)
!77 = !DILocation(line: 100, column: 5, scope: !76)
!78 = !DILocation(line: 101, column: 5, scope: !79)
!79 = distinct !DILexicalBlock(scope: !80, file: !19, line: 101, column: 5)
!80 = distinct !DILexicalBlock(scope: !73, file: !19, line: 101, column: 5)
!81 = !DILocation(line: 101, column: 5, scope: !80)
!82 = !DILocation(line: 102, column: 1, scope: !73)
!83 = distinct !DISubprogram(name: "main", scope: !19, file: !19, line: 137, type: !84, scopeLine: 138, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !87)
!84 = !DISubroutineType(types: !85)
!85 = !{!86}
!86 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!87 = !{}
!88 = !DILocalVariable(name: "t", scope: !83, file: !19, line: 139, type: !89)
!89 = !DICompositeType(tag: DW_TAG_array_type, baseType: !90, size: 64, elements: !93)
!90 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !91, line: 27, baseType: !92)
!91 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!92 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!93 = !{!94}
!94 = !DISubrange(count: 2)
!95 = !DILocation(line: 139, column: 15, scope: !83)
!96 = !DILocation(line: 147, column: 5, scope: !83)
!97 = !DILocation(line: 149, column: 5, scope: !83)
!98 = !DILocalVariable(name: "i", scope: !99, file: !19, line: 150, type: !6)
!99 = distinct !DILexicalBlock(scope: !83, file: !19, line: 150, column: 5)
!100 = !DILocation(line: 150, column: 21, scope: !99)
!101 = !DILocation(line: 150, column: 10, scope: !99)
!102 = !DILocation(line: 150, column: 28, scope: !103)
!103 = distinct !DILexicalBlock(scope: !99, file: !19, line: 150, column: 5)
!104 = !DILocation(line: 150, column: 30, scope: !103)
!105 = !DILocation(line: 150, column: 5, scope: !99)
!106 = !DILocation(line: 151, column: 33, scope: !107)
!107 = distinct !DILexicalBlock(scope: !103, file: !19, line: 150, column: 47)
!108 = !DILocation(line: 151, column: 31, scope: !107)
!109 = !DILocation(line: 151, column: 53, scope: !107)
!110 = !DILocation(line: 151, column: 45, scope: !107)
!111 = !DILocation(line: 151, column: 15, scope: !107)
!112 = !DILocation(line: 152, column: 5, scope: !107)
!113 = !DILocation(line: 150, column: 43, scope: !103)
!114 = !DILocation(line: 150, column: 5, scope: !103)
!115 = distinct !{!115, !105, !116, !117}
!116 = !DILocation(line: 152, column: 5, scope: !99)
!117 = !{!"llvm.loop.mustprogress"}
!118 = !DILocation(line: 154, column: 5, scope: !83)
!119 = !DILocation(line: 156, column: 5, scope: !83)
!120 = !DILocalVariable(name: "i", scope: !121, file: !19, line: 157, type: !6)
!121 = distinct !DILexicalBlock(scope: !83, file: !19, line: 157, column: 5)
!122 = !DILocation(line: 157, column: 21, scope: !121)
!123 = !DILocation(line: 157, column: 10, scope: !121)
!124 = !DILocation(line: 157, column: 28, scope: !125)
!125 = distinct !DILexicalBlock(scope: !121, file: !19, line: 157, column: 5)
!126 = !DILocation(line: 157, column: 30, scope: !125)
!127 = !DILocation(line: 157, column: 5, scope: !121)
!128 = !DILocation(line: 158, column: 30, scope: !129)
!129 = distinct !DILexicalBlock(scope: !125, file: !19, line: 157, column: 47)
!130 = !DILocation(line: 158, column: 28, scope: !129)
!131 = !DILocation(line: 158, column: 15, scope: !129)
!132 = !DILocation(line: 159, column: 5, scope: !129)
!133 = !DILocation(line: 157, column: 43, scope: !125)
!134 = !DILocation(line: 157, column: 5, scope: !125)
!135 = distinct !{!135, !127, !136, !117}
!136 = !DILocation(line: 159, column: 5, scope: !121)
!137 = !DILocation(line: 166, column: 5, scope: !83)
!138 = !DILocation(line: 167, column: 5, scope: !83)
!139 = !DILocation(line: 169, column: 5, scope: !83)
!140 = distinct !DISubprogram(name: "verification_loop_bound", scope: !141, file: !141, line: 79, type: !142, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!141 = !DIFile(filename: "libvsync/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "692d84b0ec631f75349f61ab8937035c")
!142 = !DISubroutineType(types: !143)
!143 = !{null, !11}
!144 = !DILocalVariable(name: "bound", arg: 1, scope: !140, file: !141, line: 79, type: !11)
!145 = !DILocation(line: 79, column: 35, scope: !140)
!146 = !DILocation(line: 81, column: 27, scope: !140)
!147 = !DILocation(line: 81, column: 5, scope: !140)
!148 = !DILocation(line: 82, column: 1, scope: !140)
!149 = distinct !DISubprogram(name: "run", scope: !19, file: !19, line: 112, type: !150, scopeLine: 113, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!150 = !DISubroutineType(types: !151)
!151 = !{!5, !5}
!152 = !DILocalVariable(name: "arg", arg: 1, scope: !149, file: !19, line: 112, type: !5)
!153 = !DILocation(line: 112, column: 11, scope: !149)
!154 = !DILocalVariable(name: "tid", scope: !149, file: !19, line: 114, type: !11)
!155 = !DILocation(line: 114, column: 15, scope: !149)
!156 = !DILocation(line: 114, column: 33, scope: !149)
!157 = !DILocation(line: 114, column: 21, scope: !149)
!158 = !DILocation(line: 118, column: 5, scope: !149)
!159 = !DILocalVariable(name: "i", scope: !160, file: !19, line: 119, type: !86)
!160 = distinct !DILexicalBlock(scope: !149, file: !19, line: 119, column: 5)
!161 = !DILocation(line: 119, column: 14, scope: !160)
!162 = !DILocation(line: 119, column: 10, scope: !160)
!163 = !DILocation(line: 119, column: 21, scope: !164)
!164 = distinct !DILexicalBlock(scope: !160, file: !19, line: 119, column: 5)
!165 = !DILocation(line: 119, column: 23, scope: !164)
!166 = !DILocation(line: 119, column: 28, scope: !164)
!167 = !DILocation(line: 119, column: 31, scope: !164)
!168 = !DILocation(line: 0, scope: !164)
!169 = !DILocation(line: 119, column: 5, scope: !160)
!170 = !DILocation(line: 123, column: 9, scope: !171)
!171 = distinct !DILexicalBlock(scope: !164, file: !19, line: 119, column: 63)
!172 = !DILocalVariable(name: "j", scope: !173, file: !19, line: 124, type: !86)
!173 = distinct !DILexicalBlock(scope: !171, file: !19, line: 124, column: 9)
!174 = !DILocation(line: 124, column: 18, scope: !173)
!175 = !DILocation(line: 124, column: 14, scope: !173)
!176 = !DILocation(line: 124, column: 25, scope: !177)
!177 = distinct !DILexicalBlock(scope: !173, file: !19, line: 124, column: 9)
!178 = !DILocation(line: 124, column: 27, scope: !177)
!179 = !DILocation(line: 124, column: 32, scope: !177)
!180 = !DILocation(line: 124, column: 35, scope: !177)
!181 = !DILocation(line: 0, scope: !177)
!182 = !DILocation(line: 124, column: 9, scope: !173)
!183 = !DILocation(line: 125, column: 21, scope: !184)
!184 = distinct !DILexicalBlock(scope: !177, file: !19, line: 124, column: 67)
!185 = !DILocation(line: 125, column: 13, scope: !184)
!186 = !DILocation(line: 126, column: 13, scope: !184)
!187 = !DILocation(line: 127, column: 9, scope: !184)
!188 = !DILocation(line: 124, column: 63, scope: !177)
!189 = !DILocation(line: 124, column: 9, scope: !177)
!190 = distinct !{!190, !182, !191, !117}
!191 = !DILocation(line: 127, column: 9, scope: !173)
!192 = !DILocation(line: 128, column: 9, scope: !171)
!193 = !DILocalVariable(name: "j", scope: !194, file: !19, line: 129, type: !86)
!194 = distinct !DILexicalBlock(scope: !171, file: !19, line: 129, column: 9)
!195 = !DILocation(line: 129, column: 18, scope: !194)
!196 = !DILocation(line: 129, column: 14, scope: !194)
!197 = !DILocation(line: 129, column: 25, scope: !198)
!198 = distinct !DILexicalBlock(scope: !194, file: !19, line: 129, column: 9)
!199 = !DILocation(line: 129, column: 27, scope: !198)
!200 = !DILocation(line: 129, column: 32, scope: !198)
!201 = !DILocation(line: 129, column: 35, scope: !198)
!202 = !DILocation(line: 0, scope: !198)
!203 = !DILocation(line: 129, column: 9, scope: !194)
!204 = !DILocation(line: 130, column: 21, scope: !205)
!205 = distinct !DILexicalBlock(scope: !198, file: !19, line: 129, column: 67)
!206 = !DILocation(line: 130, column: 13, scope: !205)
!207 = !DILocation(line: 131, column: 9, scope: !205)
!208 = !DILocation(line: 129, column: 63, scope: !198)
!209 = !DILocation(line: 129, column: 9, scope: !198)
!210 = distinct !{!210, !203, !211, !117}
!211 = !DILocation(line: 131, column: 9, scope: !194)
!212 = !DILocation(line: 132, column: 5, scope: !171)
!213 = !DILocation(line: 119, column: 59, scope: !164)
!214 = !DILocation(line: 119, column: 5, scope: !164)
!215 = distinct !{!215, !169, !216, !117}
!216 = !DILocation(line: 132, column: 5, scope: !160)
!217 = !DILocation(line: 133, column: 5, scope: !149)
!218 = distinct !DISubprogram(name: "acquire", scope: !40, file: !40, line: 18, type: !142, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !87)
!219 = !DILocalVariable(name: "tid", arg: 1, scope: !218, file: !40, line: 18, type: !11)
!220 = !DILocation(line: 18, column: 19, scope: !218)
!221 = !DILocation(line: 20, column: 5, scope: !218)
!222 = !DILocation(line: 20, column: 5, scope: !223)
!223 = distinct !DILexicalBlock(scope: !218, file: !40, line: 20, column: 5)
!224 = !DILocation(line: 20, column: 5, scope: !225)
!225 = distinct !DILexicalBlock(scope: !223, file: !40, line: 20, column: 5)
!226 = !DILocation(line: 20, column: 5, scope: !227)
!227 = distinct !DILexicalBlock(scope: !225, file: !40, line: 20, column: 5)
!228 = !DILocation(line: 21, column: 5, scope: !218)
!229 = !DILocation(line: 22, column: 1, scope: !218)
!230 = distinct !DISubprogram(name: "vmutex_acquire", scope: !42, file: !42, line: 41, type: !231, scopeLine: 42, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!231 = !DISubroutineType(types: !232)
!232 = !{null, !233}
!233 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !41, size: 32)
!234 = !DILocalVariable(name: "m", arg: 1, scope: !230, file: !42, line: 41, type: !233)
!235 = !DILocation(line: 41, column: 26, scope: !230)
!236 = !DILocation(line: 43, column: 31, scope: !237)
!237 = distinct !DILexicalBlock(scope: !230, file: !42, line: 43, column: 9)
!238 = !DILocation(line: 43, column: 9, scope: !237)
!239 = !DILocation(line: 43, column: 42, scope: !237)
!240 = !DILocation(line: 43, column: 9, scope: !230)
!241 = !DILocation(line: 44, column: 9, scope: !242)
!242 = distinct !DILexicalBlock(scope: !237, file: !42, line: 43, column: 49)
!243 = !DILocation(line: 47, column: 5, scope: !230)
!244 = !DILocation(line: 47, column: 31, scope: !230)
!245 = !DILocation(line: 47, column: 12, scope: !230)
!246 = !DILocation(line: 47, column: 38, scope: !230)
!247 = !DILocation(line: 48, column: 21, scope: !248)
!248 = distinct !DILexicalBlock(scope: !230, file: !42, line: 47, column: 44)
!249 = !DILocation(line: 48, column: 9, scope: !248)
!250 = distinct !{!250, !243, !251, !117}
!251 = !DILocation(line: 49, column: 5, scope: !230)
!252 = !DILocation(line: 50, column: 1, scope: !230)
!253 = distinct !DISubprogram(name: "release", scope: !40, file: !40, line: 25, type: !142, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !87)
!254 = !DILocalVariable(name: "tid", arg: 1, scope: !253, file: !40, line: 25, type: !11)
!255 = !DILocation(line: 25, column: 19, scope: !253)
!256 = !DILocation(line: 27, column: 5, scope: !253)
!257 = !DILocation(line: 27, column: 5, scope: !258)
!258 = distinct !DILexicalBlock(scope: !253, file: !40, line: 27, column: 5)
!259 = !DILocation(line: 27, column: 5, scope: !260)
!260 = distinct !DILexicalBlock(scope: !258, file: !40, line: 27, column: 5)
!261 = !DILocation(line: 27, column: 5, scope: !262)
!262 = distinct !DILexicalBlock(scope: !260, file: !40, line: 27, column: 5)
!263 = !DILocation(line: 28, column: 5, scope: !253)
!264 = !DILocation(line: 29, column: 1, scope: !253)
!265 = distinct !DISubprogram(name: "vmutex_release", scope: !42, file: !42, line: 57, type: !231, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!266 = !DILocalVariable(name: "m", arg: 1, scope: !265, file: !42, line: 57, type: !233)
!267 = !DILocation(line: 57, column: 26, scope: !265)
!268 = !DILocation(line: 59, column: 28, scope: !269)
!269 = distinct !DILexicalBlock(scope: !265, file: !42, line: 59, column: 9)
!270 = !DILocation(line: 59, column: 9, scope: !269)
!271 = !DILocation(line: 59, column: 35, scope: !269)
!272 = !DILocation(line: 59, column: 9, scope: !265)
!273 = !DILocation(line: 60, column: 9, scope: !274)
!274 = distinct !DILexicalBlock(scope: !269, file: !42, line: 59, column: 42)
!275 = !DILocation(line: 62, column: 17, scope: !265)
!276 = !DILocation(line: 62, column: 5, scope: !265)
!277 = !DILocation(line: 63, column: 1, scope: !265)
!278 = distinct !DISubprogram(name: "vatomic32_cmpxchg_acq", scope: !279, file: !279, line: 1110, type: !280, scopeLine: 1111, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!279 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "e869ed6c255b7830945962ef2e0d4533")
!280 = !DISubroutineType(types: !281)
!281 = !{!11, !282, !11, !11}
!282 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !43, size: 32)
!283 = !DILocalVariable(name: "a", arg: 1, scope: !278, file: !279, line: 1110, type: !282)
!284 = !DILocation(line: 1110, column: 36, scope: !278)
!285 = !DILocalVariable(name: "e", arg: 2, scope: !278, file: !279, line: 1110, type: !11)
!286 = !DILocation(line: 1110, column: 49, scope: !278)
!287 = !DILocalVariable(name: "v", arg: 3, scope: !278, file: !279, line: 1110, type: !11)
!288 = !DILocation(line: 1110, column: 62, scope: !278)
!289 = !DILocalVariable(name: "exp", scope: !278, file: !279, line: 1112, type: !11)
!290 = !DILocation(line: 1112, column: 15, scope: !278)
!291 = !DILocation(line: 1112, column: 32, scope: !278)
!292 = !DILocation(line: 1113, column: 5, scope: !278)
!293 = !{i64 2147946130}
!294 = !DILocation(line: 1114, column: 34, scope: !278)
!295 = !DILocation(line: 1114, column: 37, scope: !278)
!296 = !DILocation(line: 1114, column: 58, scope: !278)
!297 = !DILocation(line: 1114, column: 5, scope: !278)
!298 = !DILocation(line: 1117, column: 5, scope: !278)
!299 = !{i64 2147946184}
!300 = !DILocation(line: 1118, column: 12, scope: !278)
!301 = !DILocation(line: 1118, column: 5, scope: !278)
!302 = distinct !DISubprogram(name: "vatomic32_xchg_acq", scope: !279, file: !279, line: 728, type: !303, scopeLine: 729, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!303 = !DISubroutineType(types: !304)
!304 = !{!11, !282, !11}
!305 = !DILocalVariable(name: "a", arg: 1, scope: !302, file: !279, line: 728, type: !282)
!306 = !DILocation(line: 728, column: 33, scope: !302)
!307 = !DILocalVariable(name: "v", arg: 2, scope: !302, file: !279, line: 728, type: !11)
!308 = !DILocation(line: 728, column: 46, scope: !302)
!309 = !DILocation(line: 730, column: 5, scope: !302)
!310 = !{i64 2147944042}
!311 = !DILocalVariable(name: "tmp", scope: !302, file: !279, line: 731, type: !11)
!312 = !DILocation(line: 731, column: 15, scope: !302)
!313 = !DILocation(line: 732, column: 10, scope: !302)
!314 = !DILocation(line: 732, column: 13, scope: !302)
!315 = !DILocation(line: 732, column: 28, scope: !302)
!316 = !DILocation(line: 731, column: 32, scope: !302)
!317 = !DILocation(line: 733, column: 5, scope: !302)
!318 = !{i64 2147944088}
!319 = !DILocation(line: 734, column: 12, scope: !302)
!320 = !DILocation(line: 734, column: 5, scope: !302)
!321 = distinct !DISubprogram(name: "vfutex_wait", scope: !52, file: !52, line: 25, type: !322, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!322 = !DISubroutineType(types: !323)
!323 = !{null, !282, !11}
!324 = !DILocalVariable(name: "m", arg: 1, scope: !321, file: !52, line: 25, type: !282)
!325 = !DILocation(line: 25, column: 26, scope: !321)
!326 = !DILocalVariable(name: "v", arg: 2, scope: !321, file: !52, line: 25, type: !11)
!327 = !DILocation(line: 25, column: 39, scope: !321)
!328 = !DILocalVariable(name: "s", scope: !321, file: !52, line: 27, type: !11)
!329 = !DILocation(line: 27, column: 15, scope: !321)
!330 = !DILocation(line: 27, column: 19, scope: !321)
!331 = !DILocation(line: 28, column: 28, scope: !332)
!332 = distinct !DILexicalBlock(scope: !321, file: !52, line: 28, column: 9)
!333 = !DILocation(line: 28, column: 9, scope: !332)
!334 = !DILocation(line: 28, column: 34, scope: !332)
!335 = !DILocation(line: 28, column: 31, scope: !332)
!336 = !DILocation(line: 28, column: 9, scope: !321)
!337 = !DILocation(line: 29, column: 9, scope: !332)
!338 = !DILocation(line: 30, column: 38, scope: !321)
!339 = !DILocation(line: 30, column: 5, scope: !321)
!340 = !DILocation(line: 31, column: 1, scope: !321)
!341 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !279, file: !279, line: 186, type: !342, scopeLine: 187, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!342 = !DISubroutineType(types: !343)
!343 = !{!11, !282}
!344 = !DILocalVariable(name: "a", arg: 1, scope: !341, file: !279, line: 186, type: !282)
!345 = !DILocation(line: 186, column: 33, scope: !341)
!346 = !DILocation(line: 188, column: 5, scope: !341)
!347 = !{i64 2147940850}
!348 = !DILocalVariable(name: "tmp", scope: !341, file: !279, line: 189, type: !11)
!349 = !DILocation(line: 189, column: 15, scope: !341)
!350 = !DILocation(line: 190, column: 10, scope: !341)
!351 = !DILocation(line: 190, column: 13, scope: !341)
!352 = !DILocation(line: 189, column: 32, scope: !341)
!353 = !DILocation(line: 191, column: 5, scope: !341)
!354 = !{i64 2147940896}
!355 = !DILocation(line: 192, column: 12, scope: !341)
!356 = !DILocation(line: 192, column: 5, scope: !341)
!357 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !279, file: !279, line: 201, type: !342, scopeLine: 202, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!358 = !DILocalVariable(name: "a", arg: 1, scope: !357, file: !279, line: 201, type: !282)
!359 = !DILocation(line: 201, column: 33, scope: !357)
!360 = !DILocation(line: 203, column: 5, scope: !357)
!361 = !{i64 2147940934}
!362 = !DILocalVariable(name: "tmp", scope: !357, file: !279, line: 204, type: !11)
!363 = !DILocation(line: 204, column: 15, scope: !357)
!364 = !DILocation(line: 205, column: 10, scope: !357)
!365 = !DILocation(line: 205, column: 13, scope: !357)
!366 = !DILocation(line: 204, column: 32, scope: !357)
!367 = !DILocation(line: 206, column: 5, scope: !357)
!368 = !{i64 2147940980}
!369 = !DILocation(line: 207, column: 12, scope: !357)
!370 = !DILocation(line: 207, column: 5, scope: !357)
!371 = distinct !DISubprogram(name: "vatomic32_await_neq_rlx", scope: !372, file: !372, line: 4268, type: !303, scopeLine: 4269, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!372 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "c23435a61c20c52067ad3a797590fbbd")
!373 = !DILocalVariable(name: "a", arg: 1, scope: !371, file: !372, line: 4268, type: !282)
!374 = !DILocation(line: 4268, column: 38, scope: !371)
!375 = !DILocalVariable(name: "c", arg: 2, scope: !371, file: !372, line: 4268, type: !11)
!376 = !DILocation(line: 4268, column: 51, scope: !371)
!377 = !DILocalVariable(name: "cur", scope: !371, file: !372, line: 4270, type: !11)
!378 = !DILocation(line: 4270, column: 15, scope: !371)
!379 = !DILocation(line: 4271, column: 5, scope: !380)
!380 = distinct !DILexicalBlock(scope: !371, file: !372, line: 4271, column: 5)
!381 = !DILocation(line: 4271, column: 5, scope: !382)
!382 = distinct !DILexicalBlock(scope: !380, file: !372, line: 4271, column: 5)
!383 = !DILocation(line: 4272, column: 9, scope: !384)
!384 = distinct !DILexicalBlock(scope: !382, file: !372, line: 4271, column: 59)
!385 = !DILocation(line: 4272, column: 9, scope: !386)
!386 = distinct !DILexicalBlock(scope: !384, file: !372, line: 4272, column: 9)
!387 = !DILocation(line: 4273, column: 5, scope: !384)
!388 = distinct !{!388, !379, !389, !117}
!389 = !DILocation(line: 4273, column: 5, scope: !380)
!390 = !DILocation(line: 4274, column: 12, scope: !371)
!391 = !DILocation(line: 4274, column: 5, scope: !371)
!392 = distinct !DISubprogram(name: "verification_loop_begin", scope: !141, file: !141, line: 28, type: !62, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!393 = !DILocation(line: 31, column: 1, scope: !392)
!394 = distinct !DISubprogram(name: "verification_spin_start", scope: !141, file: !141, line: 33, type: !62, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!395 = !DILocation(line: 36, column: 1, scope: !394)
!396 = distinct !DISubprogram(name: "verification_spin_end", scope: !141, file: !141, line: 38, type: !397, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!397 = !DISubroutineType(types: !398)
!398 = !{null, !86}
!399 = !DILocalVariable(name: "v", arg: 1, scope: !396, file: !141, line: 38, type: !86)
!400 = !DILocation(line: 38, column: 27, scope: !396)
!401 = !DILocation(line: 41, column: 1, scope: !396)
!402 = distinct !DISubprogram(name: "vatomic32_xchg_rel", scope: !279, file: !279, line: 743, type: !303, scopeLine: 744, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!403 = !DILocalVariable(name: "a", arg: 1, scope: !402, file: !279, line: 743, type: !282)
!404 = !DILocation(line: 743, column: 33, scope: !402)
!405 = !DILocalVariable(name: "v", arg: 2, scope: !402, file: !279, line: 743, type: !11)
!406 = !DILocation(line: 743, column: 46, scope: !402)
!407 = !DILocation(line: 745, column: 5, scope: !402)
!408 = !{i64 2147944126}
!409 = !DILocalVariable(name: "tmp", scope: !402, file: !279, line: 746, type: !11)
!410 = !DILocation(line: 746, column: 15, scope: !402)
!411 = !DILocation(line: 747, column: 10, scope: !402)
!412 = !DILocation(line: 747, column: 13, scope: !402)
!413 = !DILocation(line: 747, column: 28, scope: !402)
!414 = !DILocation(line: 746, column: 32, scope: !402)
!415 = !DILocation(line: 748, column: 5, scope: !402)
!416 = !{i64 2147944172}
!417 = !DILocation(line: 749, column: 12, scope: !402)
!418 = !DILocation(line: 749, column: 5, scope: !402)
!419 = distinct !DISubprogram(name: "vfutex_wake", scope: !52, file: !52, line: 34, type: !322, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!420 = !DILocalVariable(name: "m", arg: 1, scope: !419, file: !52, line: 34, type: !282)
!421 = !DILocation(line: 34, column: 26, scope: !419)
!422 = !DILocalVariable(name: "v", arg: 2, scope: !419, file: !52, line: 34, type: !11)
!423 = !DILocation(line: 34, column: 39, scope: !419)
!424 = !DILocation(line: 36, column: 5, scope: !419)
!425 = !DILocation(line: 37, column: 1, scope: !419)
!426 = distinct !DISubprogram(name: "vatomic32_inc_rel", scope: !372, file: !372, line: 2946, type: !427, scopeLine: 2947, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!427 = !DISubroutineType(types: !428)
!428 = !{null, !282}
!429 = !DILocalVariable(name: "a", arg: 1, scope: !426, file: !372, line: 2946, type: !282)
!430 = !DILocation(line: 2946, column: 32, scope: !426)
!431 = !DILocation(line: 2948, column: 33, scope: !426)
!432 = !DILocation(line: 2948, column: 11, scope: !426)
!433 = !DILocation(line: 2949, column: 1, scope: !426)
!434 = distinct !DISubprogram(name: "vatomic32_get_inc_rel", scope: !372, file: !372, line: 2506, type: !342, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!435 = !DILocalVariable(name: "a", arg: 1, scope: !434, file: !372, line: 2506, type: !282)
!436 = !DILocation(line: 2506, column: 36, scope: !434)
!437 = !DILocation(line: 2508, column: 34, scope: !434)
!438 = !DILocation(line: 2508, column: 12, scope: !434)
!439 = !DILocation(line: 2508, column: 5, scope: !434)
!440 = distinct !DISubprogram(name: "vatomic32_get_add_rel", scope: !279, file: !279, line: 2431, type: !303, scopeLine: 2432, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!441 = !DILocalVariable(name: "a", arg: 1, scope: !440, file: !279, line: 2431, type: !282)
!442 = !DILocation(line: 2431, column: 36, scope: !440)
!443 = !DILocalVariable(name: "v", arg: 2, scope: !440, file: !279, line: 2431, type: !11)
!444 = !DILocation(line: 2431, column: 49, scope: !440)
!445 = !DILocation(line: 2433, column: 5, scope: !440)
!446 = !{i64 2147953390}
!447 = !DILocalVariable(name: "tmp", scope: !440, file: !279, line: 2434, type: !11)
!448 = !DILocation(line: 2434, column: 15, scope: !440)
!449 = !DILocation(line: 2435, column: 10, scope: !440)
!450 = !DILocation(line: 2435, column: 13, scope: !440)
!451 = !DILocation(line: 2435, column: 17, scope: !440)
!452 = !DILocation(line: 2434, column: 32, scope: !440)
!453 = !DILocation(line: 2436, column: 5, scope: !440)
!454 = !{i64 2147953436}
!455 = !DILocation(line: 2437, column: 12, scope: !440)
!456 = !DILocation(line: 2437, column: 5, scope: !440)
