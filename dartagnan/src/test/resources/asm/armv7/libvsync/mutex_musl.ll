; ModuleID = '/opt/libvsync/verify/thread/mutex_musl.c'
source_filename = "/opt/libvsync/verify/thread/mutex_musl.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.vmutex_t = type { %struct.vatomic32_s, %struct.vatomic32_s }
%struct.vatomic32_s = type { i32 }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !52
@.str = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !17
@.str.1 = private unnamed_addr constant [46 x i8] c"/opt/libvsync/include/test/boilerplate/lock.h\00", align 1, !dbg !24
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !29
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (2 + 0 + 0)\00", align 1, !dbg !33
@lock = dso_local global %struct.vmutex_t zeroinitializer, align 4, !dbg !38
@signal = internal global %struct.vatomic32_s zeroinitializer, align 4, !dbg !54

; Function Attrs: noinline nounwind optnone
define dso_local void @init() #0 !dbg !65 {
  ret void, !dbg !68
}

; Function Attrs: noinline nounwind optnone
define dso_local void @post() #0 !dbg !69 {
  ret void, !dbg !70
}

; Function Attrs: noinline nounwind optnone
define dso_local void @fini() #0 !dbg !71 {
  ret void, !dbg !72
}

; Function Attrs: noinline nounwind optnone
define dso_local void @cs() #0 !dbg !73 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !74
  %2 = add i32 %1, 1, !dbg !74
  store i32 %2, ptr @g_cs_x, align 4, !dbg !74
  %3 = load i32, ptr @g_cs_y, align 4, !dbg !75
  %4 = add i32 %3, 1, !dbg !75
  store i32 %4, ptr @g_cs_y, align 4, !dbg !75
  ret void, !dbg !76
}

; Function Attrs: noinline nounwind optnone
define dso_local void @check() #0 !dbg !77 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !78
  %2 = load i32, ptr @g_cs_y, align 4, !dbg !78
  %3 = icmp eq i32 %1, %2, !dbg !78
  br i1 %3, label %4, label %5, !dbg !81

4:                                                ; preds = %0
  br label %6, !dbg !81

5:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 100, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !78
  unreachable, !dbg !78

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !82
  %8 = icmp eq i32 %7, 2, !dbg !82
  br i1 %8, label %9, label %10, !dbg !85

9:                                                ; preds = %6
  br label %11, !dbg !85

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 101, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !82
  unreachable, !dbg !82

11:                                               ; preds = %9
  ret void, !dbg !86
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !87 {
  %1 = alloca i32, align 4
  %2 = alloca [2 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !92, !DIExpression(), !99)
  call void @init(), !dbg !100
  call void @verification_loop_bound(i32 noundef 3), !dbg !101
    #dbg_declare(ptr %3, !102, !DIExpression(), !104)
  store i32 0, ptr %3, align 4, !dbg !104
  br label %5, !dbg !105

5:                                                ; preds = %14, %0
  %6 = load i32, ptr %3, align 4, !dbg !106
  %7 = icmp ult i32 %6, 2, !dbg !108
  br i1 %7, label %8, label %17, !dbg !109

8:                                                ; preds = %5
  %9 = load i32, ptr %3, align 4, !dbg !110
  %10 = getelementptr inbounds [2 x i32], ptr %2, i32 0, i32 %9, !dbg !112
  %11 = load i32, ptr %3, align 4, !dbg !113
  %12 = inttoptr i32 %11 to ptr, !dbg !114
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #5, !dbg !115
  br label %14, !dbg !116

14:                                               ; preds = %8
  %15 = load i32, ptr %3, align 4, !dbg !117
  %16 = add i32 %15, 1, !dbg !117
  store i32 %16, ptr %3, align 4, !dbg !117
  br label %5, !dbg !118, !llvm.loop !119

17:                                               ; preds = %5
  call void @post(), !dbg !122
  call void @verification_loop_bound(i32 noundef 3), !dbg !123
    #dbg_declare(ptr %4, !124, !DIExpression(), !126)
  store i32 0, ptr %4, align 4, !dbg !126
  br label %18, !dbg !127

18:                                               ; preds = %26, %17
  %19 = load i32, ptr %4, align 4, !dbg !128
  %20 = icmp ult i32 %19, 2, !dbg !130
  br i1 %20, label %21, label %29, !dbg !131

21:                                               ; preds = %18
  %22 = load i32, ptr %4, align 4, !dbg !132
  %23 = getelementptr inbounds [2 x i32], ptr %2, i32 0, i32 %22, !dbg !134
  %24 = load i32, ptr %23, align 4, !dbg !134
  %25 = call i32 @pthread_join(i32 noundef %24, ptr noundef null), !dbg !135
  br label %26, !dbg !136

26:                                               ; preds = %21
  %27 = load i32, ptr %4, align 4, !dbg !137
  %28 = add i32 %27, 1, !dbg !137
  store i32 %28, ptr %4, align 4, !dbg !137
  br label %18, !dbg !138, !llvm.loop !139

29:                                               ; preds = %18
  call void @check(), !dbg !141
  call void @fini(), !dbg !142
  ret i32 0, !dbg !143
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_loop_bound(i32 noundef %0) #0 !dbg !144 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !148, !DIExpression(), !149)
  %3 = load i32, ptr %2, align 4, !dbg !150
  call void @__VERIFIER_loop_bound(i32 noundef %3), !dbg !151
  ret void, !dbg !152
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define internal ptr @run(ptr noundef %0) #0 !dbg !153 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !156, !DIExpression(), !157)
    #dbg_declare(ptr %3, !158, !DIExpression(), !159)
  %7 = load ptr, ptr %2, align 4, !dbg !160
  %8 = ptrtoint ptr %7 to i32, !dbg !161
  store i32 %8, ptr %3, align 4, !dbg !159
  call void @verification_loop_bound(i32 noundef 2), !dbg !162
    #dbg_declare(ptr %4, !163, !DIExpression(), !165)
  store i32 0, ptr %4, align 4, !dbg !165
  br label %9, !dbg !166

9:                                                ; preds = %64, %1
  %10 = load i32, ptr %4, align 4, !dbg !167
  %11 = icmp eq i32 %10, 0, !dbg !169
  br i1 %11, label %21, label %12, !dbg !170

12:                                               ; preds = %9
  %13 = load i32, ptr %4, align 4, !dbg !171
  %14 = icmp eq i32 %13, 1, !dbg !171
  br i1 %14, label %15, label %19, !dbg !171

15:                                               ; preds = %12
  %16 = load i32, ptr %3, align 4, !dbg !171
  %17 = add i32 %16, 1, !dbg !171
  %18 = icmp ult i32 %17, 1, !dbg !171
  br label %19

19:                                               ; preds = %15, %12
  %20 = phi i1 [ false, %12 ], [ %18, %15 ], !dbg !172
  br label %21, !dbg !170

21:                                               ; preds = %19, %9
  %22 = phi i1 [ true, %9 ], [ %20, %19 ]
  br i1 %22, label %23, label %67, !dbg !173

23:                                               ; preds = %21
  call void @verification_loop_bound(i32 noundef 2), !dbg !174
    #dbg_declare(ptr %5, !176, !DIExpression(), !178)
  store i32 0, ptr %5, align 4, !dbg !178
  br label %24, !dbg !179

24:                                               ; preds = %40, %23
  %25 = load i32, ptr %5, align 4, !dbg !180
  %26 = icmp eq i32 %25, 0, !dbg !182
  br i1 %26, label %36, label %27, !dbg !183

27:                                               ; preds = %24
  %28 = load i32, ptr %5, align 4, !dbg !184
  %29 = icmp eq i32 %28, 1, !dbg !184
  br i1 %29, label %30, label %34, !dbg !184

30:                                               ; preds = %27
  %31 = load i32, ptr %3, align 4, !dbg !184
  %32 = add i32 %31, 1, !dbg !184
  %33 = icmp ult i32 %32, 1, !dbg !184
  br label %34

34:                                               ; preds = %30, %27
  %35 = phi i1 [ false, %27 ], [ %33, %30 ], !dbg !185
  br label %36, !dbg !183

36:                                               ; preds = %34, %24
  %37 = phi i1 [ true, %24 ], [ %35, %34 ]
  br i1 %37, label %38, label %43, !dbg !186

38:                                               ; preds = %36
  %39 = load i32, ptr %3, align 4, !dbg !187
  call void @acquire(i32 noundef %39), !dbg !189
  call void @cs(), !dbg !190
  br label %40, !dbg !191

40:                                               ; preds = %38
  %41 = load i32, ptr %5, align 4, !dbg !192
  %42 = add nsw i32 %41, 1, !dbg !192
  store i32 %42, ptr %5, align 4, !dbg !192
  br label %24, !dbg !193, !llvm.loop !194

43:                                               ; preds = %36
  call void @verification_loop_bound(i32 noundef 2), !dbg !196
    #dbg_declare(ptr %6, !197, !DIExpression(), !199)
  store i32 0, ptr %6, align 4, !dbg !199
  br label %44, !dbg !200

44:                                               ; preds = %60, %43
  %45 = load i32, ptr %6, align 4, !dbg !201
  %46 = icmp eq i32 %45, 0, !dbg !203
  br i1 %46, label %56, label %47, !dbg !204

47:                                               ; preds = %44
  %48 = load i32, ptr %6, align 4, !dbg !205
  %49 = icmp eq i32 %48, 1, !dbg !205
  br i1 %49, label %50, label %54, !dbg !205

50:                                               ; preds = %47
  %51 = load i32, ptr %3, align 4, !dbg !205
  %52 = add i32 %51, 1, !dbg !205
  %53 = icmp ult i32 %52, 1, !dbg !205
  br label %54

54:                                               ; preds = %50, %47
  %55 = phi i1 [ false, %47 ], [ %53, %50 ], !dbg !206
  br label %56, !dbg !204

56:                                               ; preds = %54, %44
  %57 = phi i1 [ true, %44 ], [ %55, %54 ]
  br i1 %57, label %58, label %63, !dbg !207

58:                                               ; preds = %56
  %59 = load i32, ptr %3, align 4, !dbg !208
  call void @release(i32 noundef %59), !dbg !210
  br label %60, !dbg !211

60:                                               ; preds = %58
  %61 = load i32, ptr %6, align 4, !dbg !212
  %62 = add nsw i32 %61, 1, !dbg !212
  store i32 %62, ptr %6, align 4, !dbg !212
  br label %44, !dbg !213, !llvm.loop !214

63:                                               ; preds = %56
  br label %64, !dbg !216

64:                                               ; preds = %63
  %65 = load i32, ptr %4, align 4, !dbg !217
  %66 = add nsw i32 %65, 1, !dbg !217
  store i32 %66, ptr %4, align 4, !dbg !217
  br label %9, !dbg !218, !llvm.loop !219

67:                                               ; preds = %21
  ret ptr null, !dbg !221
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define dso_local void @acquire(i32 noundef %0) #0 !dbg !222 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !223, !DIExpression(), !224)
  br label %3, !dbg !225

3:                                                ; preds = %1
  br label %4, !dbg !226

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !228
  br label %6, !dbg !228

6:                                                ; preds = %4
  br label %7, !dbg !230

7:                                                ; preds = %6
  br label %8, !dbg !228

8:                                                ; preds = %7
  br label %9, !dbg !226

9:                                                ; preds = %8
  call void @vmutex_acquire(ptr noundef @lock), !dbg !232
  ret void, !dbg !233
}

; Function Attrs: noinline nounwind optnone
define internal void @vmutex_acquire(ptr noundef %0) #0 !dbg !234 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !238, !DIExpression(), !239)
  %3 = load ptr, ptr %2, align 4, !dbg !240
  %4 = getelementptr inbounds %struct.vmutex_t, ptr %3, i32 0, i32 0, !dbg !242
  %5 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %4, i32 noundef 0, i32 noundef 1), !dbg !243
  %6 = icmp eq i32 %5, 0, !dbg !244
  br i1 %6, label %7, label %8, !dbg !245

7:                                                ; preds = %1
  br label %27, !dbg !246

8:                                                ; preds = %1
  call void @vatomic_fence_rlx(), !dbg !248
  br label %9, !dbg !249

9:                                                ; preds = %22, %8
  %10 = load ptr, ptr %2, align 4, !dbg !250
  %11 = getelementptr inbounds %struct.vmutex_t, ptr %10, i32 0, i32 0, !dbg !251
  %12 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %11, i32 noundef 0, i32 noundef 1), !dbg !252
  %13 = icmp ne i32 %12, 0, !dbg !253
  br i1 %13, label %14, label %27, !dbg !249

14:                                               ; preds = %9
  call void @vatomic_fence_rlx(), !dbg !254
  %15 = load ptr, ptr %2, align 4, !dbg !256
  %16 = getelementptr inbounds %struct.vmutex_t, ptr %15, i32 0, i32 1, !dbg !257
  call void @vatomic32_inc_rlx(ptr noundef %16), !dbg !258
  %17 = load ptr, ptr %2, align 4, !dbg !259
  %18 = getelementptr inbounds %struct.vmutex_t, ptr %17, i32 0, i32 0, !dbg !261
  %19 = call i32 @vatomic32_cmpxchg_rlx(ptr noundef %18, i32 noundef 1, i32 noundef 2), !dbg !262
  %20 = icmp ne i32 %19, 1, !dbg !263
  br i1 %20, label %21, label %22, !dbg !264

21:                                               ; preds = %14
  call void @vatomic_fence_rlx(), !dbg !265
  br label %22, !dbg !267

22:                                               ; preds = %21, %14
  %23 = load ptr, ptr %2, align 4, !dbg !268
  %24 = getelementptr inbounds %struct.vmutex_t, ptr %23, i32 0, i32 0, !dbg !269
  call void @vfutex_wait(ptr noundef %24, i32 noundef 2), !dbg !270
  %25 = load ptr, ptr %2, align 4, !dbg !271
  %26 = getelementptr inbounds %struct.vmutex_t, ptr %25, i32 0, i32 1, !dbg !272
  call void @vatomic32_dec_rlx(ptr noundef %26), !dbg !273
  br label %9, !dbg !249, !llvm.loop !274

27:                                               ; preds = %7, %9
  ret void, !dbg !276
}

; Function Attrs: noinline nounwind optnone
define dso_local void @release(i32 noundef %0) #0 !dbg !277 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !278, !DIExpression(), !279)
  br label %3, !dbg !280

3:                                                ; preds = %1
  br label %4, !dbg !281

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !283
  br label %6, !dbg !283

6:                                                ; preds = %4
  br label %7, !dbg !285

7:                                                ; preds = %6
  br label %8, !dbg !283

8:                                                ; preds = %7
  br label %9, !dbg !281

9:                                                ; preds = %8
  call void @vmutex_release(ptr noundef @lock), !dbg !287
  ret void, !dbg !288
}

; Function Attrs: noinline nounwind optnone
define internal void @vmutex_release(ptr noundef %0) #0 !dbg !289 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !290, !DIExpression(), !291)
    #dbg_declare(ptr %3, !292, !DIExpression(), !293)
  %4 = load ptr, ptr %2, align 4, !dbg !294
  %5 = getelementptr inbounds %struct.vmutex_t, ptr %4, i32 0, i32 0, !dbg !295
  %6 = call i32 @vatomic32_xchg_rel(ptr noundef %5, i32 noundef 0), !dbg !296
  store i32 %6, ptr %3, align 4, !dbg !293
  %7 = load ptr, ptr %2, align 4, !dbg !297
  %8 = getelementptr inbounds %struct.vmutex_t, ptr %7, i32 0, i32 1, !dbg !299
  %9 = call i32 @vatomic32_read_rlx(ptr noundef %8), !dbg !300
  %10 = icmp ugt i32 %9, 0, !dbg !301
  br i1 %10, label %14, label %11, !dbg !302

11:                                               ; preds = %1
  %12 = load i32, ptr %3, align 4, !dbg !303
  %13 = icmp ne i32 %12, 1, !dbg !304
  br i1 %13, label %14, label %17, !dbg !305

14:                                               ; preds = %11, %1
  %15 = load ptr, ptr %2, align 4, !dbg !306
  %16 = getelementptr inbounds %struct.vmutex_t, ptr %15, i32 0, i32 0, !dbg !308
  call void @vfutex_wake(ptr noundef %16, i32 noundef 1), !dbg !309
  br label %17, !dbg !310

17:                                               ; preds = %14, %11
  ret void, !dbg !311
}

declare void @__VERIFIER_loop_bound(i32 noundef) #3

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_cmpxchg_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !312 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !317, !DIExpression(), !318)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !319, !DIExpression(), !320)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !321, !DIExpression(), !322)
    #dbg_declare(ptr %7, !323, !DIExpression(), !324)
  %10 = load i32, ptr %5, align 4, !dbg !325
  store i32 %10, ptr %7, align 4, !dbg !324
  call void asm sideeffect "", "~{memory}"() #5, !dbg !326, !srcloc !327
  %11 = load ptr, ptr %4, align 4, !dbg !328
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !329
  %13 = load i32, ptr %6, align 4, !dbg !330
  store i32 %13, ptr %8, align 4, !dbg !331
  %14 = load i32, ptr %7, align 4, !dbg !331
  %15 = load i32, ptr %8, align 4, !dbg !331
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 acquire acquire, align 4, !dbg !331
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !331
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !331
  br i1 %18, label %20, label %19, !dbg !331

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !331
  br label %20, !dbg !331

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !331
  store i8 %21, ptr %9, align 1, !dbg !331
  %22 = load i8, ptr %9, align 1, !dbg !331
  %23 = trunc i8 %22 to i1, !dbg !331
  call void asm sideeffect "", "~{memory}"() #5, !dbg !332, !srcloc !333
  %24 = load i32, ptr %7, align 4, !dbg !334
  ret i32 %24, !dbg !335
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic_fence_rlx() #0 !dbg !336 {
  ret void, !dbg !337
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_inc_rlx(ptr noundef %0) #0 !dbg !338 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !342, !DIExpression(), !343)
  %3 = load ptr, ptr %2, align 4, !dbg !344
  %4 = call i32 @vatomic32_get_inc_rlx(ptr noundef %3), !dbg !345
  ret void, !dbg !346
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_cmpxchg_rlx(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !347 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !348, !DIExpression(), !349)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !350, !DIExpression(), !351)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !352, !DIExpression(), !353)
    #dbg_declare(ptr %7, !354, !DIExpression(), !355)
  %10 = load i32, ptr %5, align 4, !dbg !356
  store i32 %10, ptr %7, align 4, !dbg !355
  call void asm sideeffect "", "~{memory}"() #5, !dbg !357, !srcloc !358
  %11 = load ptr, ptr %4, align 4, !dbg !359
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !360
  %13 = load i32, ptr %6, align 4, !dbg !361
  store i32 %13, ptr %8, align 4, !dbg !362
  %14 = load i32, ptr %7, align 4, !dbg !362
  %15 = load i32, ptr %8, align 4, !dbg !362
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 monotonic monotonic, align 4, !dbg !362
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !362
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !362
  br i1 %18, label %20, label %19, !dbg !362

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !362
  br label %20, !dbg !362

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !362
  store i8 %21, ptr %9, align 1, !dbg !362
  %22 = load i8, ptr %9, align 1, !dbg !362
  %23 = trunc i8 %22 to i1, !dbg !362
  call void asm sideeffect "", "~{memory}"() #5, !dbg !363, !srcloc !364
  %24 = load i32, ptr %7, align 4, !dbg !365
  ret i32 %24, !dbg !366
}

; Function Attrs: noinline nounwind optnone
define internal void @vfutex_wait(ptr noundef %0, i32 noundef %1) #0 !dbg !367 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !370, !DIExpression(), !371)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !372, !DIExpression(), !373)
    #dbg_declare(ptr %5, !374, !DIExpression(), !375)
  %6 = call i32 @vatomic32_read_acq(ptr noundef @signal), !dbg !376
  store i32 %6, ptr %5, align 4, !dbg !375
  %7 = load ptr, ptr %3, align 4, !dbg !377
  %8 = call i32 @vatomic32_read_rlx(ptr noundef %7), !dbg !379
  %9 = load i32, ptr %4, align 4, !dbg !380
  %10 = icmp ne i32 %8, %9, !dbg !381
  br i1 %10, label %11, label %12, !dbg !382

11:                                               ; preds = %2
  br label %15, !dbg !383

12:                                               ; preds = %2
  %13 = load i32, ptr %5, align 4, !dbg !384
  %14 = call i32 @vatomic32_await_neq_rlx(ptr noundef @signal, i32 noundef %13), !dbg !385
  br label %15, !dbg !386

15:                                               ; preds = %12, %11
  ret void, !dbg !386
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_dec_rlx(ptr noundef %0) #0 !dbg !387 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !388, !DIExpression(), !389)
  %3 = load ptr, ptr %2, align 4, !dbg !390
  %4 = call i32 @vatomic32_get_dec_rlx(ptr noundef %3), !dbg !391
  ret void, !dbg !392
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_inc_rlx(ptr noundef %0) #0 !dbg !393 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !396, !DIExpression(), !397)
  %3 = load ptr, ptr %2, align 4, !dbg !398
  %4 = call i32 @vatomic32_get_add_rlx(ptr noundef %3, i32 noundef 1), !dbg !399
  ret i32 %4, !dbg !400
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_add_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !401 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !404, !DIExpression(), !405)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !406, !DIExpression(), !407)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !408, !srcloc !409
    #dbg_declare(ptr %5, !410, !DIExpression(), !411)
  %8 = load ptr, ptr %3, align 4, !dbg !412
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !413
  %10 = load i32, ptr %4, align 4, !dbg !414
  store i32 %10, ptr %6, align 4, !dbg !415
  %11 = load i32, ptr %6, align 4, !dbg !415
  %12 = atomicrmw add ptr %9, i32 %11 monotonic, align 4, !dbg !415
  store i32 %12, ptr %7, align 4, !dbg !415
  %13 = load i32, ptr %7, align 4, !dbg !415
  store i32 %13, ptr %5, align 4, !dbg !411
  call void asm sideeffect "", "~{memory}"() #5, !dbg !416, !srcloc !417
  %14 = load i32, ptr %5, align 4, !dbg !418
  ret i32 %14, !dbg !419
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !420 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !421, !DIExpression(), !422)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !423, !srcloc !424
    #dbg_declare(ptr %3, !425, !DIExpression(), !426)
  %5 = load ptr, ptr %2, align 4, !dbg !427
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !428
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !429
  store i32 %7, ptr %4, align 4, !dbg !429
  %8 = load i32, ptr %4, align 4, !dbg !429
  store i32 %8, ptr %3, align 4, !dbg !426
  call void asm sideeffect "", "~{memory}"() #5, !dbg !430, !srcloc !431
  %9 = load i32, ptr %3, align 4, !dbg !432
  ret i32 %9, !dbg !433
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !434 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !435, !DIExpression(), !436)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !437, !srcloc !438
    #dbg_declare(ptr %3, !439, !DIExpression(), !440)
  %5 = load ptr, ptr %2, align 4, !dbg !441
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !442
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !443
  store i32 %7, ptr %4, align 4, !dbg !443
  %8 = load i32, ptr %4, align 4, !dbg !443
  store i32 %8, ptr %3, align 4, !dbg !440
  call void asm sideeffect "", "~{memory}"() #5, !dbg !444, !srcloc !445
  %9 = load i32, ptr %3, align 4, !dbg !446
  ret i32 %9, !dbg !447
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_neq_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !448 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !449, !DIExpression(), !450)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !451, !DIExpression(), !452)
    #dbg_declare(ptr %5, !453, !DIExpression(), !454)
  store i32 0, ptr %5, align 4, !dbg !454
  call void @verification_loop_begin(), !dbg !455
  br label %6, !dbg !455

6:                                                ; preds = %20, %2
  call void @verification_spin_start(), !dbg !457
  %7 = load ptr, ptr %3, align 4, !dbg !457
  %8 = call i32 @vatomic32_read_rlx(ptr noundef %7), !dbg !457
  store i32 %8, ptr %5, align 4, !dbg !457
  %9 = load i32, ptr %5, align 4, !dbg !457
  %10 = load i32, ptr %4, align 4, !dbg !457
  %11 = icmp eq i32 %9, %10, !dbg !457
  br i1 %11, label %12, label %13, !dbg !457

12:                                               ; preds = %6
  br label %14, !dbg !457

13:                                               ; preds = %6
  call void @verification_spin_end(i32 noundef 1), !dbg !457
  br label %14, !dbg !457

14:                                               ; preds = %13, %12
  %15 = phi i32 [ 1, %12 ], [ 0, %13 ], !dbg !457
  %16 = icmp ne i32 %15, 0, !dbg !455
  br i1 %16, label %17, label %21, !dbg !455

17:                                               ; preds = %14
  br label %18, !dbg !459

18:                                               ; preds = %17
  br label %19, !dbg !461

19:                                               ; preds = %18
  br label %20, !dbg !463

20:                                               ; preds = %19
  call void @verification_spin_end(i32 noundef 0), !dbg !457
  br label %6, !dbg !457, !llvm.loop !464

21:                                               ; preds = %14
  %22 = load i32, ptr %5, align 4, !dbg !466
  ret i32 %22, !dbg !467
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_loop_begin() #0 !dbg !468 {
  ret void, !dbg !469
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_start() #0 !dbg !470 {
  ret void, !dbg !471
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_end(i32 noundef %0) #0 !dbg !472 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !475, !DIExpression(), !476)
  ret void, !dbg !477
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_dec_rlx(ptr noundef %0) #0 !dbg !478 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !479, !DIExpression(), !480)
  %3 = load ptr, ptr %2, align 4, !dbg !481
  %4 = call i32 @vatomic32_get_sub_rlx(ptr noundef %3, i32 noundef 1), !dbg !482
  ret i32 %4, !dbg !483
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_sub_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !484 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !485, !DIExpression(), !486)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !487, !DIExpression(), !488)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !489, !srcloc !490
    #dbg_declare(ptr %5, !491, !DIExpression(), !492)
  %8 = load ptr, ptr %3, align 4, !dbg !493
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !494
  %10 = load i32, ptr %4, align 4, !dbg !495
  store i32 %10, ptr %6, align 4, !dbg !496
  %11 = load i32, ptr %6, align 4, !dbg !496
  %12 = atomicrmw sub ptr %9, i32 %11 monotonic, align 4, !dbg !496
  store i32 %12, ptr %7, align 4, !dbg !496
  %13 = load i32, ptr %7, align 4, !dbg !496
  store i32 %13, ptr %5, align 4, !dbg !492
  call void asm sideeffect "", "~{memory}"() #5, !dbg !497, !srcloc !498
  %14 = load i32, ptr %5, align 4, !dbg !499
  ret i32 %14, !dbg !500
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_xchg_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !501 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !502, !DIExpression(), !503)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !504, !DIExpression(), !505)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !506, !srcloc !507
    #dbg_declare(ptr %5, !508, !DIExpression(), !509)
  %8 = load ptr, ptr %3, align 4, !dbg !510
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !511
  %10 = load i32, ptr %4, align 4, !dbg !512
  store i32 %10, ptr %6, align 4, !dbg !513
  %11 = load i32, ptr %6, align 4, !dbg !513
  %12 = atomicrmw xchg ptr %9, i32 %11 release, align 4, !dbg !513
  store i32 %12, ptr %7, align 4, !dbg !513
  %13 = load i32, ptr %7, align 4, !dbg !513
  store i32 %13, ptr %5, align 4, !dbg !509
  call void asm sideeffect "", "~{memory}"() #5, !dbg !514, !srcloc !515
  %14 = load i32, ptr %5, align 4, !dbg !516
  ret i32 %14, !dbg !517
}

; Function Attrs: noinline nounwind optnone
define internal void @vfutex_wake(ptr noundef %0, i32 noundef %1) #0 !dbg !518 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !519, !DIExpression(), !520)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !521, !DIExpression(), !522)
  call void @vatomic32_inc_rel(ptr noundef @signal), !dbg !523
  ret void, !dbg !524
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_inc_rel(ptr noundef %0) #0 !dbg !525 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !526, !DIExpression(), !527)
  %3 = load ptr, ptr %2, align 4, !dbg !528
  %4 = call i32 @vatomic32_get_inc_rel(ptr noundef %3), !dbg !529
  ret void, !dbg !530
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_inc_rel(ptr noundef %0) #0 !dbg !531 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !532, !DIExpression(), !533)
  %3 = load ptr, ptr %2, align 4, !dbg !534
  %4 = call i32 @vatomic32_get_add_rel(ptr noundef %3, i32 noundef 1), !dbg !535
  ret i32 %4, !dbg !536
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_add_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !537 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !538, !DIExpression(), !539)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !540, !DIExpression(), !541)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !542, !srcloc !543
    #dbg_declare(ptr %5, !544, !DIExpression(), !545)
  %8 = load ptr, ptr %3, align 4, !dbg !546
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !547
  %10 = load i32, ptr %4, align 4, !dbg !548
  store i32 %10, ptr %6, align 4, !dbg !549
  %11 = load i32, ptr %6, align 4, !dbg !549
  %12 = atomicrmw add ptr %9, i32 %11 release, align 4, !dbg !549
  store i32 %12, ptr %7, align 4, !dbg !549
  %13 = load i32, ptr %7, align 4, !dbg !549
  store i32 %13, ptr %5, align 4, !dbg !545
  call void asm sideeffect "", "~{memory}"() #5, !dbg !550, !srcloc !551
  %14 = load i32, ptr %5, align 4, !dbg !552
  ret i32 %14, !dbg !553
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!57, !58, !59, !60, !61, !62, !63}
!llvm.ident = !{!64}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !19, line: 88, type: !11, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !16, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/verify/thread/mutex_musl.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "66c5005b48db13db1039e73f8f6a0aa0")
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
!16 = !{!17, !24, !29, !33, !38, !0, !52, !54}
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
!40 = !DIFile(filename: "libvsync/verify/thread/mutex_musl.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "66c5005b48db13db1039e73f8f6a0aa0")
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "vmutex_t", file: !42, line: 44, baseType: !43)
!42 = !DIFile(filename: "libvsync/include/vsync/thread/mutex/musl.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "dcf3f50c4f91489d4fa9f547acb513b6")
!43 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !42, line: 41, size: 64, elements: !44)
!44 = !{!45, !51}
!45 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !43, file: !42, line: 42, baseType: !46, size: 32, align: 32)
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !47, line: 35, baseType: !48)
!47 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!48 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !47, line: 33, size: 32, align: 32, elements: !49)
!49 = !{!50}
!50 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !48, file: !47, line: 34, baseType: !11, size: 32)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "waiters", scope: !43, file: !42, line: 43, baseType: !46, size: 32, align: 32, offset: 32)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !19, line: 89, type: !11, isLocal: true, isDefinition: true)
!54 = !DIGlobalVariableExpression(var: !55, expr: !DIExpression())
!55 = distinct !DIGlobalVariable(name: "signal", scope: !2, file: !56, line: 22, type: !46, isLocal: true, isDefinition: true)
!56 = !DIFile(filename: "libvsync/include/vsync/thread/internal/futex.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "9c9107207a10dd4ce4ed05f08835e0d8")
!57 = !{i32 7, !"Dwarf Version", i32 5}
!58 = !{i32 2, !"Debug Info Version", i32 3}
!59 = !{i32 1, !"wchar_size", i32 4}
!60 = !{i32 1, !"min_enum_size", i32 4}
!61 = !{i32 8, !"PIC Level", i32 2}
!62 = !{i32 7, !"PIE Level", i32 2}
!63 = !{i32 7, !"frame-pointer", i32 2}
!64 = !{!"Debian clang version 19.1.7 (3+b1)"}
!65 = distinct !DISubprogram(name: "init", scope: !19, file: !19, line: 56, type: !66, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!66 = !DISubroutineType(types: !67)
!67 = !{null}
!68 = !DILocation(line: 58, column: 1, scope: !65)
!69 = distinct !DISubprogram(name: "post", scope: !19, file: !19, line: 65, type: !66, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!70 = !DILocation(line: 67, column: 1, scope: !69)
!71 = distinct !DISubprogram(name: "fini", scope: !19, file: !19, line: 74, type: !66, scopeLine: 75, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!72 = !DILocation(line: 76, column: 1, scope: !71)
!73 = distinct !DISubprogram(name: "cs", scope: !19, file: !19, line: 92, type: !66, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!74 = !DILocation(line: 94, column: 11, scope: !73)
!75 = !DILocation(line: 95, column: 11, scope: !73)
!76 = !DILocation(line: 96, column: 1, scope: !73)
!77 = distinct !DISubprogram(name: "check", scope: !19, file: !19, line: 98, type: !66, scopeLine: 99, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!78 = !DILocation(line: 100, column: 5, scope: !79)
!79 = distinct !DILexicalBlock(scope: !80, file: !19, line: 100, column: 5)
!80 = distinct !DILexicalBlock(scope: !77, file: !19, line: 100, column: 5)
!81 = !DILocation(line: 100, column: 5, scope: !80)
!82 = !DILocation(line: 101, column: 5, scope: !83)
!83 = distinct !DILexicalBlock(scope: !84, file: !19, line: 101, column: 5)
!84 = distinct !DILexicalBlock(scope: !77, file: !19, line: 101, column: 5)
!85 = !DILocation(line: 101, column: 5, scope: !84)
!86 = !DILocation(line: 102, column: 1, scope: !77)
!87 = distinct !DISubprogram(name: "main", scope: !19, file: !19, line: 137, type: !88, scopeLine: 138, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !91)
!88 = !DISubroutineType(types: !89)
!89 = !{!90}
!90 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!91 = !{}
!92 = !DILocalVariable(name: "t", scope: !87, file: !19, line: 139, type: !93)
!93 = !DICompositeType(tag: DW_TAG_array_type, baseType: !94, size: 64, elements: !97)
!94 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !95, line: 27, baseType: !96)
!95 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!96 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!97 = !{!98}
!98 = !DISubrange(count: 2)
!99 = !DILocation(line: 139, column: 15, scope: !87)
!100 = !DILocation(line: 147, column: 5, scope: !87)
!101 = !DILocation(line: 149, column: 5, scope: !87)
!102 = !DILocalVariable(name: "i", scope: !103, file: !19, line: 150, type: !6)
!103 = distinct !DILexicalBlock(scope: !87, file: !19, line: 150, column: 5)
!104 = !DILocation(line: 150, column: 21, scope: !103)
!105 = !DILocation(line: 150, column: 10, scope: !103)
!106 = !DILocation(line: 150, column: 28, scope: !107)
!107 = distinct !DILexicalBlock(scope: !103, file: !19, line: 150, column: 5)
!108 = !DILocation(line: 150, column: 30, scope: !107)
!109 = !DILocation(line: 150, column: 5, scope: !103)
!110 = !DILocation(line: 151, column: 33, scope: !111)
!111 = distinct !DILexicalBlock(scope: !107, file: !19, line: 150, column: 47)
!112 = !DILocation(line: 151, column: 31, scope: !111)
!113 = !DILocation(line: 151, column: 53, scope: !111)
!114 = !DILocation(line: 151, column: 45, scope: !111)
!115 = !DILocation(line: 151, column: 15, scope: !111)
!116 = !DILocation(line: 152, column: 5, scope: !111)
!117 = !DILocation(line: 150, column: 43, scope: !107)
!118 = !DILocation(line: 150, column: 5, scope: !107)
!119 = distinct !{!119, !109, !120, !121}
!120 = !DILocation(line: 152, column: 5, scope: !103)
!121 = !{!"llvm.loop.mustprogress"}
!122 = !DILocation(line: 154, column: 5, scope: !87)
!123 = !DILocation(line: 156, column: 5, scope: !87)
!124 = !DILocalVariable(name: "i", scope: !125, file: !19, line: 157, type: !6)
!125 = distinct !DILexicalBlock(scope: !87, file: !19, line: 157, column: 5)
!126 = !DILocation(line: 157, column: 21, scope: !125)
!127 = !DILocation(line: 157, column: 10, scope: !125)
!128 = !DILocation(line: 157, column: 28, scope: !129)
!129 = distinct !DILexicalBlock(scope: !125, file: !19, line: 157, column: 5)
!130 = !DILocation(line: 157, column: 30, scope: !129)
!131 = !DILocation(line: 157, column: 5, scope: !125)
!132 = !DILocation(line: 158, column: 30, scope: !133)
!133 = distinct !DILexicalBlock(scope: !129, file: !19, line: 157, column: 47)
!134 = !DILocation(line: 158, column: 28, scope: !133)
!135 = !DILocation(line: 158, column: 15, scope: !133)
!136 = !DILocation(line: 159, column: 5, scope: !133)
!137 = !DILocation(line: 157, column: 43, scope: !129)
!138 = !DILocation(line: 157, column: 5, scope: !129)
!139 = distinct !{!139, !131, !140, !121}
!140 = !DILocation(line: 159, column: 5, scope: !125)
!141 = !DILocation(line: 166, column: 5, scope: !87)
!142 = !DILocation(line: 167, column: 5, scope: !87)
!143 = !DILocation(line: 169, column: 5, scope: !87)
!144 = distinct !DISubprogram(name: "verification_loop_bound", scope: !145, file: !145, line: 79, type: !146, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!145 = !DIFile(filename: "libvsync/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "692d84b0ec631f75349f61ab8937035c")
!146 = !DISubroutineType(types: !147)
!147 = !{null, !11}
!148 = !DILocalVariable(name: "bound", arg: 1, scope: !144, file: !145, line: 79, type: !11)
!149 = !DILocation(line: 79, column: 35, scope: !144)
!150 = !DILocation(line: 81, column: 27, scope: !144)
!151 = !DILocation(line: 81, column: 5, scope: !144)
!152 = !DILocation(line: 82, column: 1, scope: !144)
!153 = distinct !DISubprogram(name: "run", scope: !19, file: !19, line: 112, type: !154, scopeLine: 113, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!154 = !DISubroutineType(types: !155)
!155 = !{!5, !5}
!156 = !DILocalVariable(name: "arg", arg: 1, scope: !153, file: !19, line: 112, type: !5)
!157 = !DILocation(line: 112, column: 11, scope: !153)
!158 = !DILocalVariable(name: "tid", scope: !153, file: !19, line: 114, type: !11)
!159 = !DILocation(line: 114, column: 15, scope: !153)
!160 = !DILocation(line: 114, column: 33, scope: !153)
!161 = !DILocation(line: 114, column: 21, scope: !153)
!162 = !DILocation(line: 118, column: 5, scope: !153)
!163 = !DILocalVariable(name: "i", scope: !164, file: !19, line: 119, type: !90)
!164 = distinct !DILexicalBlock(scope: !153, file: !19, line: 119, column: 5)
!165 = !DILocation(line: 119, column: 14, scope: !164)
!166 = !DILocation(line: 119, column: 10, scope: !164)
!167 = !DILocation(line: 119, column: 21, scope: !168)
!168 = distinct !DILexicalBlock(scope: !164, file: !19, line: 119, column: 5)
!169 = !DILocation(line: 119, column: 23, scope: !168)
!170 = !DILocation(line: 119, column: 28, scope: !168)
!171 = !DILocation(line: 119, column: 31, scope: !168)
!172 = !DILocation(line: 0, scope: !168)
!173 = !DILocation(line: 119, column: 5, scope: !164)
!174 = !DILocation(line: 123, column: 9, scope: !175)
!175 = distinct !DILexicalBlock(scope: !168, file: !19, line: 119, column: 63)
!176 = !DILocalVariable(name: "j", scope: !177, file: !19, line: 124, type: !90)
!177 = distinct !DILexicalBlock(scope: !175, file: !19, line: 124, column: 9)
!178 = !DILocation(line: 124, column: 18, scope: !177)
!179 = !DILocation(line: 124, column: 14, scope: !177)
!180 = !DILocation(line: 124, column: 25, scope: !181)
!181 = distinct !DILexicalBlock(scope: !177, file: !19, line: 124, column: 9)
!182 = !DILocation(line: 124, column: 27, scope: !181)
!183 = !DILocation(line: 124, column: 32, scope: !181)
!184 = !DILocation(line: 124, column: 35, scope: !181)
!185 = !DILocation(line: 0, scope: !181)
!186 = !DILocation(line: 124, column: 9, scope: !177)
!187 = !DILocation(line: 125, column: 21, scope: !188)
!188 = distinct !DILexicalBlock(scope: !181, file: !19, line: 124, column: 67)
!189 = !DILocation(line: 125, column: 13, scope: !188)
!190 = !DILocation(line: 126, column: 13, scope: !188)
!191 = !DILocation(line: 127, column: 9, scope: !188)
!192 = !DILocation(line: 124, column: 63, scope: !181)
!193 = !DILocation(line: 124, column: 9, scope: !181)
!194 = distinct !{!194, !186, !195, !121}
!195 = !DILocation(line: 127, column: 9, scope: !177)
!196 = !DILocation(line: 128, column: 9, scope: !175)
!197 = !DILocalVariable(name: "j", scope: !198, file: !19, line: 129, type: !90)
!198 = distinct !DILexicalBlock(scope: !175, file: !19, line: 129, column: 9)
!199 = !DILocation(line: 129, column: 18, scope: !198)
!200 = !DILocation(line: 129, column: 14, scope: !198)
!201 = !DILocation(line: 129, column: 25, scope: !202)
!202 = distinct !DILexicalBlock(scope: !198, file: !19, line: 129, column: 9)
!203 = !DILocation(line: 129, column: 27, scope: !202)
!204 = !DILocation(line: 129, column: 32, scope: !202)
!205 = !DILocation(line: 129, column: 35, scope: !202)
!206 = !DILocation(line: 0, scope: !202)
!207 = !DILocation(line: 129, column: 9, scope: !198)
!208 = !DILocation(line: 130, column: 21, scope: !209)
!209 = distinct !DILexicalBlock(scope: !202, file: !19, line: 129, column: 67)
!210 = !DILocation(line: 130, column: 13, scope: !209)
!211 = !DILocation(line: 131, column: 9, scope: !209)
!212 = !DILocation(line: 129, column: 63, scope: !202)
!213 = !DILocation(line: 129, column: 9, scope: !202)
!214 = distinct !{!214, !207, !215, !121}
!215 = !DILocation(line: 131, column: 9, scope: !198)
!216 = !DILocation(line: 132, column: 5, scope: !175)
!217 = !DILocation(line: 119, column: 59, scope: !168)
!218 = !DILocation(line: 119, column: 5, scope: !168)
!219 = distinct !{!219, !173, !220, !121}
!220 = !DILocation(line: 132, column: 5, scope: !164)
!221 = !DILocation(line: 133, column: 5, scope: !153)
!222 = distinct !DISubprogram(name: "acquire", scope: !40, file: !40, line: 18, type: !146, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !91)
!223 = !DILocalVariable(name: "tid", arg: 1, scope: !222, file: !40, line: 18, type: !11)
!224 = !DILocation(line: 18, column: 19, scope: !222)
!225 = !DILocation(line: 20, column: 5, scope: !222)
!226 = !DILocation(line: 20, column: 5, scope: !227)
!227 = distinct !DILexicalBlock(scope: !222, file: !40, line: 20, column: 5)
!228 = !DILocation(line: 20, column: 5, scope: !229)
!229 = distinct !DILexicalBlock(scope: !227, file: !40, line: 20, column: 5)
!230 = !DILocation(line: 20, column: 5, scope: !231)
!231 = distinct !DILexicalBlock(scope: !229, file: !40, line: 20, column: 5)
!232 = !DILocation(line: 21, column: 5, scope: !222)
!233 = !DILocation(line: 22, column: 1, scope: !222)
!234 = distinct !DISubprogram(name: "vmutex_acquire", scope: !42, file: !42, line: 63, type: !235, scopeLine: 64, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!235 = !DISubroutineType(types: !236)
!236 = !{null, !237}
!237 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !41, size: 32)
!238 = !DILocalVariable(name: "m", arg: 1, scope: !234, file: !42, line: 63, type: !237)
!239 = !DILocation(line: 63, column: 26, scope: !234)
!240 = !DILocation(line: 65, column: 32, scope: !241)
!241 = distinct !DILexicalBlock(scope: !234, file: !42, line: 65, column: 9)
!242 = !DILocation(line: 65, column: 35, scope: !241)
!243 = !DILocation(line: 65, column: 9, scope: !241)
!244 = !DILocation(line: 65, column: 49, scope: !241)
!245 = !DILocation(line: 65, column: 9, scope: !234)
!246 = !DILocation(line: 66, column: 9, scope: !247)
!247 = distinct !DILexicalBlock(scope: !241, file: !42, line: 65, column: 56)
!248 = !DILocation(line: 68, column: 5, scope: !234)
!249 = !DILocation(line: 78, column: 5, scope: !234)
!250 = !DILocation(line: 78, column: 35, scope: !234)
!251 = !DILocation(line: 78, column: 38, scope: !234)
!252 = !DILocation(line: 78, column: 12, scope: !234)
!253 = !DILocation(line: 78, column: 52, scope: !234)
!254 = !DILocation(line: 79, column: 9, scope: !255)
!255 = distinct !DILexicalBlock(scope: !234, file: !42, line: 78, column: 59)
!256 = !DILocation(line: 80, column: 28, scope: !255)
!257 = !DILocation(line: 80, column: 31, scope: !255)
!258 = !DILocation(line: 80, column: 9, scope: !255)
!259 = !DILocation(line: 81, column: 36, scope: !260)
!260 = distinct !DILexicalBlock(scope: !255, file: !42, line: 81, column: 13)
!261 = !DILocation(line: 81, column: 39, scope: !260)
!262 = !DILocation(line: 81, column: 13, scope: !260)
!263 = !DILocation(line: 81, column: 53, scope: !260)
!264 = !DILocation(line: 81, column: 13, scope: !255)
!265 = !DILocation(line: 82, column: 13, scope: !266)
!266 = distinct !DILexicalBlock(scope: !260, file: !42, line: 81, column: 60)
!267 = !DILocation(line: 83, column: 9, scope: !266)
!268 = !DILocation(line: 84, column: 22, scope: !255)
!269 = !DILocation(line: 84, column: 25, scope: !255)
!270 = !DILocation(line: 84, column: 9, scope: !255)
!271 = !DILocation(line: 85, column: 28, scope: !255)
!272 = !DILocation(line: 85, column: 31, scope: !255)
!273 = !DILocation(line: 85, column: 9, scope: !255)
!274 = distinct !{!274, !249, !275, !121}
!275 = !DILocation(line: 86, column: 5, scope: !234)
!276 = !DILocation(line: 87, column: 1, scope: !234)
!277 = distinct !DISubprogram(name: "release", scope: !40, file: !40, line: 25, type: !146, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !91)
!278 = !DILocalVariable(name: "tid", arg: 1, scope: !277, file: !40, line: 25, type: !11)
!279 = !DILocation(line: 25, column: 19, scope: !277)
!280 = !DILocation(line: 27, column: 5, scope: !277)
!281 = !DILocation(line: 27, column: 5, scope: !282)
!282 = distinct !DILexicalBlock(scope: !277, file: !40, line: 27, column: 5)
!283 = !DILocation(line: 27, column: 5, scope: !284)
!284 = distinct !DILexicalBlock(scope: !282, file: !40, line: 27, column: 5)
!285 = !DILocation(line: 27, column: 5, scope: !286)
!286 = distinct !DILexicalBlock(scope: !284, file: !40, line: 27, column: 5)
!287 = !DILocation(line: 28, column: 5, scope: !277)
!288 = !DILocation(line: 29, column: 1, scope: !277)
!289 = distinct !DISubprogram(name: "vmutex_release", scope: !42, file: !42, line: 94, type: !235, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!290 = !DILocalVariable(name: "m", arg: 1, scope: !289, file: !42, line: 94, type: !237)
!291 = !DILocation(line: 94, column: 26, scope: !289)
!292 = !DILocalVariable(name: "old", scope: !289, file: !42, line: 96, type: !11)
!293 = !DILocation(line: 96, column: 15, scope: !289)
!294 = !DILocation(line: 96, column: 41, scope: !289)
!295 = !DILocation(line: 96, column: 44, scope: !289)
!296 = !DILocation(line: 96, column: 21, scope: !289)
!297 = !DILocation(line: 97, column: 29, scope: !298)
!298 = distinct !DILexicalBlock(scope: !289, file: !42, line: 97, column: 9)
!299 = !DILocation(line: 97, column: 32, scope: !298)
!300 = !DILocation(line: 97, column: 9, scope: !298)
!301 = !DILocation(line: 97, column: 41, scope: !298)
!302 = !DILocation(line: 97, column: 46, scope: !298)
!303 = !DILocation(line: 97, column: 49, scope: !298)
!304 = !DILocation(line: 97, column: 53, scope: !298)
!305 = !DILocation(line: 97, column: 9, scope: !289)
!306 = !DILocation(line: 98, column: 22, scope: !307)
!307 = distinct !DILexicalBlock(scope: !298, file: !42, line: 97, column: 60)
!308 = !DILocation(line: 98, column: 25, scope: !307)
!309 = !DILocation(line: 98, column: 9, scope: !307)
!310 = !DILocation(line: 99, column: 5, scope: !307)
!311 = !DILocation(line: 100, column: 1, scope: !289)
!312 = distinct !DISubprogram(name: "vatomic32_cmpxchg_acq", scope: !313, file: !313, line: 1110, type: !314, scopeLine: 1111, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!313 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "e869ed6c255b7830945962ef2e0d4533")
!314 = !DISubroutineType(types: !315)
!315 = !{!11, !316, !11, !11}
!316 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 32)
!317 = !DILocalVariable(name: "a", arg: 1, scope: !312, file: !313, line: 1110, type: !316)
!318 = !DILocation(line: 1110, column: 36, scope: !312)
!319 = !DILocalVariable(name: "e", arg: 2, scope: !312, file: !313, line: 1110, type: !11)
!320 = !DILocation(line: 1110, column: 49, scope: !312)
!321 = !DILocalVariable(name: "v", arg: 3, scope: !312, file: !313, line: 1110, type: !11)
!322 = !DILocation(line: 1110, column: 62, scope: !312)
!323 = !DILocalVariable(name: "exp", scope: !312, file: !313, line: 1112, type: !11)
!324 = !DILocation(line: 1112, column: 15, scope: !312)
!325 = !DILocation(line: 1112, column: 32, scope: !312)
!326 = !DILocation(line: 1113, column: 5, scope: !312)
!327 = !{i64 2147946130}
!328 = !DILocation(line: 1114, column: 34, scope: !312)
!329 = !DILocation(line: 1114, column: 37, scope: !312)
!330 = !DILocation(line: 1114, column: 58, scope: !312)
!331 = !DILocation(line: 1114, column: 5, scope: !312)
!332 = !DILocation(line: 1117, column: 5, scope: !312)
!333 = !{i64 2147946184}
!334 = !DILocation(line: 1118, column: 12, scope: !312)
!335 = !DILocation(line: 1118, column: 5, scope: !312)
!336 = distinct !DISubprogram(name: "vatomic_fence_rlx", scope: !313, file: !313, line: 64, type: !66, scopeLine: 65, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!337 = !DILocation(line: 69, column: 1, scope: !336)
!338 = distinct !DISubprogram(name: "vatomic32_inc_rlx", scope: !339, file: !339, line: 2957, type: !340, scopeLine: 2958, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!339 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "c23435a61c20c52067ad3a797590fbbd")
!340 = !DISubroutineType(types: !341)
!341 = !{null, !316}
!342 = !DILocalVariable(name: "a", arg: 1, scope: !338, file: !339, line: 2957, type: !316)
!343 = !DILocation(line: 2957, column: 32, scope: !338)
!344 = !DILocation(line: 2959, column: 33, scope: !338)
!345 = !DILocation(line: 2959, column: 11, scope: !338)
!346 = !DILocation(line: 2960, column: 1, scope: !338)
!347 = distinct !DISubprogram(name: "vatomic32_cmpxchg_rlx", scope: !313, file: !313, line: 1144, type: !314, scopeLine: 1145, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!348 = !DILocalVariable(name: "a", arg: 1, scope: !347, file: !313, line: 1144, type: !316)
!349 = !DILocation(line: 1144, column: 36, scope: !347)
!350 = !DILocalVariable(name: "e", arg: 2, scope: !347, file: !313, line: 1144, type: !11)
!351 = !DILocation(line: 1144, column: 49, scope: !347)
!352 = !DILocalVariable(name: "v", arg: 3, scope: !347, file: !313, line: 1144, type: !11)
!353 = !DILocation(line: 1144, column: 62, scope: !347)
!354 = !DILocalVariable(name: "exp", scope: !347, file: !313, line: 1146, type: !11)
!355 = !DILocation(line: 1146, column: 15, scope: !347)
!356 = !DILocation(line: 1146, column: 32, scope: !347)
!357 = !DILocation(line: 1147, column: 5, scope: !347)
!358 = !{i64 2147946314}
!359 = !DILocation(line: 1148, column: 34, scope: !347)
!360 = !DILocation(line: 1148, column: 37, scope: !347)
!361 = !DILocation(line: 1148, column: 58, scope: !347)
!362 = !DILocation(line: 1148, column: 5, scope: !347)
!363 = !DILocation(line: 1151, column: 5, scope: !347)
!364 = !{i64 2147946368}
!365 = !DILocation(line: 1152, column: 12, scope: !347)
!366 = !DILocation(line: 1152, column: 5, scope: !347)
!367 = distinct !DISubprogram(name: "vfutex_wait", scope: !56, file: !56, line: 25, type: !368, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!368 = !DISubroutineType(types: !369)
!369 = !{null, !316, !11}
!370 = !DILocalVariable(name: "m", arg: 1, scope: !367, file: !56, line: 25, type: !316)
!371 = !DILocation(line: 25, column: 26, scope: !367)
!372 = !DILocalVariable(name: "v", arg: 2, scope: !367, file: !56, line: 25, type: !11)
!373 = !DILocation(line: 25, column: 39, scope: !367)
!374 = !DILocalVariable(name: "s", scope: !367, file: !56, line: 27, type: !11)
!375 = !DILocation(line: 27, column: 15, scope: !367)
!376 = !DILocation(line: 27, column: 19, scope: !367)
!377 = !DILocation(line: 28, column: 28, scope: !378)
!378 = distinct !DILexicalBlock(scope: !367, file: !56, line: 28, column: 9)
!379 = !DILocation(line: 28, column: 9, scope: !378)
!380 = !DILocation(line: 28, column: 34, scope: !378)
!381 = !DILocation(line: 28, column: 31, scope: !378)
!382 = !DILocation(line: 28, column: 9, scope: !367)
!383 = !DILocation(line: 29, column: 9, scope: !378)
!384 = !DILocation(line: 30, column: 38, scope: !367)
!385 = !DILocation(line: 30, column: 5, scope: !367)
!386 = !DILocation(line: 31, column: 1, scope: !367)
!387 = distinct !DISubprogram(name: "vatomic32_dec_rlx", scope: !339, file: !339, line: 4065, type: !340, scopeLine: 4066, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!388 = !DILocalVariable(name: "a", arg: 1, scope: !387, file: !339, line: 4065, type: !316)
!389 = !DILocation(line: 4065, column: 32, scope: !387)
!390 = !DILocation(line: 4067, column: 33, scope: !387)
!391 = !DILocation(line: 4067, column: 11, scope: !387)
!392 = !DILocation(line: 4068, column: 1, scope: !387)
!393 = distinct !DISubprogram(name: "vatomic32_get_inc_rlx", scope: !339, file: !339, line: 2517, type: !394, scopeLine: 2518, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!394 = !DISubroutineType(types: !395)
!395 = !{!11, !316}
!396 = !DILocalVariable(name: "a", arg: 1, scope: !393, file: !339, line: 2517, type: !316)
!397 = !DILocation(line: 2517, column: 36, scope: !393)
!398 = !DILocation(line: 2519, column: 34, scope: !393)
!399 = !DILocation(line: 2519, column: 12, scope: !393)
!400 = !DILocation(line: 2519, column: 5, scope: !393)
!401 = distinct !DISubprogram(name: "vatomic32_get_add_rlx", scope: !313, file: !313, line: 2446, type: !402, scopeLine: 2447, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!402 = !DISubroutineType(types: !403)
!403 = !{!11, !316, !11}
!404 = !DILocalVariable(name: "a", arg: 1, scope: !401, file: !313, line: 2446, type: !316)
!405 = !DILocation(line: 2446, column: 36, scope: !401)
!406 = !DILocalVariable(name: "v", arg: 2, scope: !401, file: !313, line: 2446, type: !11)
!407 = !DILocation(line: 2446, column: 49, scope: !401)
!408 = !DILocation(line: 2448, column: 5, scope: !401)
!409 = !{i64 2147953474}
!410 = !DILocalVariable(name: "tmp", scope: !401, file: !313, line: 2449, type: !11)
!411 = !DILocation(line: 2449, column: 15, scope: !401)
!412 = !DILocation(line: 2450, column: 10, scope: !401)
!413 = !DILocation(line: 2450, column: 13, scope: !401)
!414 = !DILocation(line: 2450, column: 17, scope: !401)
!415 = !DILocation(line: 2449, column: 32, scope: !401)
!416 = !DILocation(line: 2451, column: 5, scope: !401)
!417 = !{i64 2147953520}
!418 = !DILocation(line: 2452, column: 12, scope: !401)
!419 = !DILocation(line: 2452, column: 5, scope: !401)
!420 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !313, file: !313, line: 186, type: !394, scopeLine: 187, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!421 = !DILocalVariable(name: "a", arg: 1, scope: !420, file: !313, line: 186, type: !316)
!422 = !DILocation(line: 186, column: 33, scope: !420)
!423 = !DILocation(line: 188, column: 5, scope: !420)
!424 = !{i64 2147940850}
!425 = !DILocalVariable(name: "tmp", scope: !420, file: !313, line: 189, type: !11)
!426 = !DILocation(line: 189, column: 15, scope: !420)
!427 = !DILocation(line: 190, column: 10, scope: !420)
!428 = !DILocation(line: 190, column: 13, scope: !420)
!429 = !DILocation(line: 189, column: 32, scope: !420)
!430 = !DILocation(line: 191, column: 5, scope: !420)
!431 = !{i64 2147940896}
!432 = !DILocation(line: 192, column: 12, scope: !420)
!433 = !DILocation(line: 192, column: 5, scope: !420)
!434 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !313, file: !313, line: 201, type: !394, scopeLine: 202, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!435 = !DILocalVariable(name: "a", arg: 1, scope: !434, file: !313, line: 201, type: !316)
!436 = !DILocation(line: 201, column: 33, scope: !434)
!437 = !DILocation(line: 203, column: 5, scope: !434)
!438 = !{i64 2147940934}
!439 = !DILocalVariable(name: "tmp", scope: !434, file: !313, line: 204, type: !11)
!440 = !DILocation(line: 204, column: 15, scope: !434)
!441 = !DILocation(line: 205, column: 10, scope: !434)
!442 = !DILocation(line: 205, column: 13, scope: !434)
!443 = !DILocation(line: 204, column: 32, scope: !434)
!444 = !DILocation(line: 206, column: 5, scope: !434)
!445 = !{i64 2147940980}
!446 = !DILocation(line: 207, column: 12, scope: !434)
!447 = !DILocation(line: 207, column: 5, scope: !434)
!448 = distinct !DISubprogram(name: "vatomic32_await_neq_rlx", scope: !339, file: !339, line: 4268, type: !402, scopeLine: 4269, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!449 = !DILocalVariable(name: "a", arg: 1, scope: !448, file: !339, line: 4268, type: !316)
!450 = !DILocation(line: 4268, column: 38, scope: !448)
!451 = !DILocalVariable(name: "c", arg: 2, scope: !448, file: !339, line: 4268, type: !11)
!452 = !DILocation(line: 4268, column: 51, scope: !448)
!453 = !DILocalVariable(name: "cur", scope: !448, file: !339, line: 4270, type: !11)
!454 = !DILocation(line: 4270, column: 15, scope: !448)
!455 = !DILocation(line: 4271, column: 5, scope: !456)
!456 = distinct !DILexicalBlock(scope: !448, file: !339, line: 4271, column: 5)
!457 = !DILocation(line: 4271, column: 5, scope: !458)
!458 = distinct !DILexicalBlock(scope: !456, file: !339, line: 4271, column: 5)
!459 = !DILocation(line: 4272, column: 9, scope: !460)
!460 = distinct !DILexicalBlock(scope: !458, file: !339, line: 4271, column: 59)
!461 = !DILocation(line: 4272, column: 9, scope: !462)
!462 = distinct !DILexicalBlock(scope: !460, file: !339, line: 4272, column: 9)
!463 = !DILocation(line: 4273, column: 5, scope: !460)
!464 = distinct !{!464, !455, !465, !121}
!465 = !DILocation(line: 4273, column: 5, scope: !456)
!466 = !DILocation(line: 4274, column: 12, scope: !448)
!467 = !DILocation(line: 4274, column: 5, scope: !448)
!468 = distinct !DISubprogram(name: "verification_loop_begin", scope: !145, file: !145, line: 28, type: !66, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!469 = !DILocation(line: 31, column: 1, scope: !468)
!470 = distinct !DISubprogram(name: "verification_spin_start", scope: !145, file: !145, line: 33, type: !66, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!471 = !DILocation(line: 36, column: 1, scope: !470)
!472 = distinct !DISubprogram(name: "verification_spin_end", scope: !145, file: !145, line: 38, type: !473, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!473 = !DISubroutineType(types: !474)
!474 = !{null, !90}
!475 = !DILocalVariable(name: "v", arg: 1, scope: !472, file: !145, line: 38, type: !90)
!476 = !DILocation(line: 38, column: 27, scope: !472)
!477 = !DILocation(line: 41, column: 1, scope: !472)
!478 = distinct !DISubprogram(name: "vatomic32_get_dec_rlx", scope: !339, file: !339, line: 3625, type: !394, scopeLine: 3626, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!479 = !DILocalVariable(name: "a", arg: 1, scope: !478, file: !339, line: 3625, type: !316)
!480 = !DILocation(line: 3625, column: 36, scope: !478)
!481 = !DILocation(line: 3627, column: 34, scope: !478)
!482 = !DILocation(line: 3627, column: 12, scope: !478)
!483 = !DILocation(line: 3627, column: 5, scope: !478)
!484 = distinct !DISubprogram(name: "vatomic32_get_sub_rlx", scope: !313, file: !313, line: 2750, type: !402, scopeLine: 2751, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!485 = !DILocalVariable(name: "a", arg: 1, scope: !484, file: !313, line: 2750, type: !316)
!486 = !DILocation(line: 2750, column: 36, scope: !484)
!487 = !DILocalVariable(name: "v", arg: 2, scope: !484, file: !313, line: 2750, type: !11)
!488 = !DILocation(line: 2750, column: 49, scope: !484)
!489 = !DILocation(line: 2752, column: 5, scope: !484)
!490 = !{i64 2147955154}
!491 = !DILocalVariable(name: "tmp", scope: !484, file: !313, line: 2753, type: !11)
!492 = !DILocation(line: 2753, column: 15, scope: !484)
!493 = !DILocation(line: 2754, column: 10, scope: !484)
!494 = !DILocation(line: 2754, column: 13, scope: !484)
!495 = !DILocation(line: 2754, column: 17, scope: !484)
!496 = !DILocation(line: 2753, column: 21, scope: !484)
!497 = !DILocation(line: 2755, column: 5, scope: !484)
!498 = !{i64 2147955200}
!499 = !DILocation(line: 2756, column: 12, scope: !484)
!500 = !DILocation(line: 2756, column: 5, scope: !484)
!501 = distinct !DISubprogram(name: "vatomic32_xchg_rel", scope: !313, file: !313, line: 743, type: !402, scopeLine: 744, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!502 = !DILocalVariable(name: "a", arg: 1, scope: !501, file: !313, line: 743, type: !316)
!503 = !DILocation(line: 743, column: 33, scope: !501)
!504 = !DILocalVariable(name: "v", arg: 2, scope: !501, file: !313, line: 743, type: !11)
!505 = !DILocation(line: 743, column: 46, scope: !501)
!506 = !DILocation(line: 745, column: 5, scope: !501)
!507 = !{i64 2147944126}
!508 = !DILocalVariable(name: "tmp", scope: !501, file: !313, line: 746, type: !11)
!509 = !DILocation(line: 746, column: 15, scope: !501)
!510 = !DILocation(line: 747, column: 10, scope: !501)
!511 = !DILocation(line: 747, column: 13, scope: !501)
!512 = !DILocation(line: 747, column: 28, scope: !501)
!513 = !DILocation(line: 746, column: 32, scope: !501)
!514 = !DILocation(line: 748, column: 5, scope: !501)
!515 = !{i64 2147944172}
!516 = !DILocation(line: 749, column: 12, scope: !501)
!517 = !DILocation(line: 749, column: 5, scope: !501)
!518 = distinct !DISubprogram(name: "vfutex_wake", scope: !56, file: !56, line: 34, type: !368, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!519 = !DILocalVariable(name: "m", arg: 1, scope: !518, file: !56, line: 34, type: !316)
!520 = !DILocation(line: 34, column: 26, scope: !518)
!521 = !DILocalVariable(name: "v", arg: 2, scope: !518, file: !56, line: 34, type: !11)
!522 = !DILocation(line: 34, column: 39, scope: !518)
!523 = !DILocation(line: 36, column: 5, scope: !518)
!524 = !DILocation(line: 37, column: 1, scope: !518)
!525 = distinct !DISubprogram(name: "vatomic32_inc_rel", scope: !339, file: !339, line: 2946, type: !340, scopeLine: 2947, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!526 = !DILocalVariable(name: "a", arg: 1, scope: !525, file: !339, line: 2946, type: !316)
!527 = !DILocation(line: 2946, column: 32, scope: !525)
!528 = !DILocation(line: 2948, column: 33, scope: !525)
!529 = !DILocation(line: 2948, column: 11, scope: !525)
!530 = !DILocation(line: 2949, column: 1, scope: !525)
!531 = distinct !DISubprogram(name: "vatomic32_get_inc_rel", scope: !339, file: !339, line: 2506, type: !394, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!532 = !DILocalVariable(name: "a", arg: 1, scope: !531, file: !339, line: 2506, type: !316)
!533 = !DILocation(line: 2506, column: 36, scope: !531)
!534 = !DILocation(line: 2508, column: 34, scope: !531)
!535 = !DILocation(line: 2508, column: 12, scope: !531)
!536 = !DILocation(line: 2508, column: 5, scope: !531)
!537 = distinct !DISubprogram(name: "vatomic32_get_add_rel", scope: !313, file: !313, line: 2431, type: !402, scopeLine: 2432, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!538 = !DILocalVariable(name: "a", arg: 1, scope: !537, file: !313, line: 2431, type: !316)
!539 = !DILocation(line: 2431, column: 36, scope: !537)
!540 = !DILocalVariable(name: "v", arg: 2, scope: !537, file: !313, line: 2431, type: !11)
!541 = !DILocation(line: 2431, column: 49, scope: !537)
!542 = !DILocation(line: 2433, column: 5, scope: !537)
!543 = !{i64 2147953390}
!544 = !DILocalVariable(name: "tmp", scope: !537, file: !313, line: 2434, type: !11)
!545 = !DILocation(line: 2434, column: 15, scope: !537)
!546 = !DILocation(line: 2435, column: 10, scope: !537)
!547 = !DILocation(line: 2435, column: 13, scope: !537)
!548 = !DILocation(line: 2435, column: 17, scope: !537)
!549 = !DILocation(line: 2434, column: 32, scope: !537)
!550 = !DILocation(line: 2436, column: 5, scope: !537)
!551 = !{i64 2147953436}
!552 = !DILocation(line: 2437, column: 12, scope: !537)
!553 = !DILocation(line: 2437, column: 5, scope: !537)
