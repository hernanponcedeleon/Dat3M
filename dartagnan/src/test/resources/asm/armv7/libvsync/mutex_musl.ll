; ModuleID = '/opt/libvsync/verify/thread/mutex_musl.c'
source_filename = "/opt/libvsync/verify/thread/mutex_musl.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.vmutex_t = type { %struct.vatomic32_s, %struct.vatomic32_s }
%struct.vatomic32_s = type { i32 }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !52
@.str = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !17
@.str.1 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/test/include/test/boilerplate/lock.h\00", align 1, !dbg !24
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !29
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (2 + 0 + 0)\00", align 1, !dbg !33
@lock = dso_local global %struct.vmutex_t zeroinitializer, align 4, !dbg !38
@g_signal = internal global %struct.vatomic32_s zeroinitializer, align 4, !dbg !54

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
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 117, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !78
  unreachable, !dbg !78

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !82
  %8 = icmp eq i32 %7, 2, !dbg !82
  br i1 %8, label %9, label %10, !dbg !85

9:                                                ; preds = %6
  br label %11, !dbg !85

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 118, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !82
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
    #dbg_declare(ptr %3, !101, !DIExpression(), !103)
  store i32 0, ptr %3, align 4, !dbg !103
  br label %5, !dbg !104

5:                                                ; preds = %14, %0
  %6 = load i32, ptr %3, align 4, !dbg !105
  %7 = icmp ult i32 %6, 2, !dbg !107
  br i1 %7, label %8, label %17, !dbg !108

8:                                                ; preds = %5
  %9 = load i32, ptr %3, align 4, !dbg !109
  %10 = getelementptr inbounds [2 x i32], ptr %2, i32 0, i32 %9, !dbg !111
  %11 = load i32, ptr %3, align 4, !dbg !112
  %12 = inttoptr i32 %11 to ptr, !dbg !113
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #5, !dbg !114
  br label %14, !dbg !115

14:                                               ; preds = %8
  %15 = load i32, ptr %3, align 4, !dbg !116
  %16 = add i32 %15, 1, !dbg !116
  store i32 %16, ptr %3, align 4, !dbg !116
  br label %5, !dbg !117, !llvm.loop !118

17:                                               ; preds = %5
  call void @post(), !dbg !121
    #dbg_declare(ptr %4, !122, !DIExpression(), !124)
  store i32 0, ptr %4, align 4, !dbg !124
  br label %18, !dbg !125

18:                                               ; preds = %26, %17
  %19 = load i32, ptr %4, align 4, !dbg !126
  %20 = icmp ult i32 %19, 2, !dbg !128
  br i1 %20, label %21, label %29, !dbg !129

21:                                               ; preds = %18
  %22 = load i32, ptr %4, align 4, !dbg !130
  %23 = getelementptr inbounds [2 x i32], ptr %2, i32 0, i32 %22, !dbg !132
  %24 = load i32, ptr %23, align 4, !dbg !132
  %25 = call i32 @pthread_join(i32 noundef %24, ptr noundef null), !dbg !133
  br label %26, !dbg !134

26:                                               ; preds = %21
  %27 = load i32, ptr %4, align 4, !dbg !135
  %28 = add i32 %27, 1, !dbg !135
  store i32 %28, ptr %4, align 4, !dbg !135
  br label %18, !dbg !136, !llvm.loop !137

29:                                               ; preds = %18
  call void @check(), !dbg !139
  call void @fini(), !dbg !140
  ret i32 0, !dbg !141
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define internal ptr @run(ptr noundef %0) #0 !dbg !142 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !145, !DIExpression(), !146)
    #dbg_declare(ptr %3, !147, !DIExpression(), !148)
  %7 = load ptr, ptr %2, align 4, !dbg !149
  %8 = ptrtoint ptr %7 to i32, !dbg !150
  store i32 %8, ptr %3, align 4, !dbg !148
    #dbg_declare(ptr %4, !151, !DIExpression(), !153)
  store i32 0, ptr %4, align 4, !dbg !153
  br label %9, !dbg !154

9:                                                ; preds = %64, %1
  %10 = load i32, ptr %4, align 4, !dbg !155
  %11 = icmp eq i32 %10, 0, !dbg !157
  br i1 %11, label %21, label %12, !dbg !158

12:                                               ; preds = %9
  %13 = load i32, ptr %4, align 4, !dbg !159
  %14 = icmp eq i32 %13, 1, !dbg !159
  br i1 %14, label %15, label %19, !dbg !159

15:                                               ; preds = %12
  %16 = load i32, ptr %3, align 4, !dbg !159
  %17 = add i32 %16, 1, !dbg !159
  %18 = icmp ult i32 %17, 1, !dbg !159
  br label %19

19:                                               ; preds = %15, %12
  %20 = phi i1 [ false, %12 ], [ %18, %15 ], !dbg !160
  br label %21, !dbg !158

21:                                               ; preds = %19, %9
  %22 = phi i1 [ true, %9 ], [ %20, %19 ]
  br i1 %22, label %23, label %67, !dbg !161

23:                                               ; preds = %21
    #dbg_declare(ptr %5, !162, !DIExpression(), !165)
  store i32 0, ptr %5, align 4, !dbg !165
  br label %24, !dbg !166

24:                                               ; preds = %40, %23
  %25 = load i32, ptr %5, align 4, !dbg !167
  %26 = icmp eq i32 %25, 0, !dbg !169
  br i1 %26, label %36, label %27, !dbg !170

27:                                               ; preds = %24
  %28 = load i32, ptr %5, align 4, !dbg !171
  %29 = icmp eq i32 %28, 1, !dbg !171
  br i1 %29, label %30, label %34, !dbg !171

30:                                               ; preds = %27
  %31 = load i32, ptr %3, align 4, !dbg !171
  %32 = add i32 %31, 1, !dbg !171
  %33 = icmp ult i32 %32, 1, !dbg !171
  br label %34

34:                                               ; preds = %30, %27
  %35 = phi i1 [ false, %27 ], [ %33, %30 ], !dbg !172
  br label %36, !dbg !170

36:                                               ; preds = %34, %24
  %37 = phi i1 [ true, %24 ], [ %35, %34 ]
  br i1 %37, label %38, label %43, !dbg !173

38:                                               ; preds = %36
  %39 = load i32, ptr %3, align 4, !dbg !174
  call void @acquire(i32 noundef %39), !dbg !176
  call void @cs(), !dbg !177
  br label %40, !dbg !178

40:                                               ; preds = %38
  %41 = load i32, ptr %5, align 4, !dbg !179
  %42 = add nsw i32 %41, 1, !dbg !179
  store i32 %42, ptr %5, align 4, !dbg !179
  br label %24, !dbg !180, !llvm.loop !181

43:                                               ; preds = %36
    #dbg_declare(ptr %6, !183, !DIExpression(), !185)
  store i32 0, ptr %6, align 4, !dbg !185
  br label %44, !dbg !186

44:                                               ; preds = %60, %43
  %45 = load i32, ptr %6, align 4, !dbg !187
  %46 = icmp eq i32 %45, 0, !dbg !189
  br i1 %46, label %56, label %47, !dbg !190

47:                                               ; preds = %44
  %48 = load i32, ptr %6, align 4, !dbg !191
  %49 = icmp eq i32 %48, 1, !dbg !191
  br i1 %49, label %50, label %54, !dbg !191

50:                                               ; preds = %47
  %51 = load i32, ptr %3, align 4, !dbg !191
  %52 = add i32 %51, 1, !dbg !191
  %53 = icmp ult i32 %52, 1, !dbg !191
  br label %54

54:                                               ; preds = %50, %47
  %55 = phi i1 [ false, %47 ], [ %53, %50 ], !dbg !192
  br label %56, !dbg !190

56:                                               ; preds = %54, %44
  %57 = phi i1 [ true, %44 ], [ %55, %54 ]
  br i1 %57, label %58, label %63, !dbg !193

58:                                               ; preds = %56
  %59 = load i32, ptr %3, align 4, !dbg !194
  call void @release(i32 noundef %59), !dbg !196
  br label %60, !dbg !197

60:                                               ; preds = %58
  %61 = load i32, ptr %6, align 4, !dbg !198
  %62 = add nsw i32 %61, 1, !dbg !198
  store i32 %62, ptr %6, align 4, !dbg !198
  br label %44, !dbg !199, !llvm.loop !200

63:                                               ; preds = %56
  br label %64, !dbg !202

64:                                               ; preds = %63
  %65 = load i32, ptr %4, align 4, !dbg !203
  %66 = add nsw i32 %65, 1, !dbg !203
  store i32 %66, ptr %4, align 4, !dbg !203
  br label %9, !dbg !204, !llvm.loop !205

67:                                               ; preds = %21
  ret ptr null, !dbg !207
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define dso_local void @acquire(i32 noundef %0) #0 !dbg !208 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !211, !DIExpression(), !212)
  br label %3, !dbg !213

3:                                                ; preds = %1
  br label %4, !dbg !214

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !216
  br label %6, !dbg !216

6:                                                ; preds = %4
  br label %7, !dbg !218

7:                                                ; preds = %6
  br label %8, !dbg !216

8:                                                ; preds = %7
  br label %9, !dbg !214

9:                                                ; preds = %8
  call void @vmutex_acquire(ptr noundef @lock), !dbg !220
  ret void, !dbg !221
}

; Function Attrs: noinline nounwind optnone
define internal void @vmutex_acquire(ptr noundef %0) #0 !dbg !222 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !226, !DIExpression(), !227)
  %3 = load ptr, ptr %2, align 4, !dbg !228
  %4 = getelementptr inbounds %struct.vmutex_t, ptr %3, i32 0, i32 0, !dbg !230
  %5 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %4, i32 noundef 0, i32 noundef 1), !dbg !231
  %6 = icmp eq i32 %5, 0, !dbg !232
  br i1 %6, label %7, label %8, !dbg !233

7:                                                ; preds = %1
  br label %27, !dbg !234

8:                                                ; preds = %1
  call void @vatomic_fence_rlx(), !dbg !236
  br label %9, !dbg !237

9:                                                ; preds = %22, %8
  %10 = load ptr, ptr %2, align 4, !dbg !238
  %11 = getelementptr inbounds %struct.vmutex_t, ptr %10, i32 0, i32 0, !dbg !239
  %12 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %11, i32 noundef 0, i32 noundef 1), !dbg !240
  %13 = icmp ne i32 %12, 0, !dbg !241
  br i1 %13, label %14, label %27, !dbg !237

14:                                               ; preds = %9
  call void @vatomic_fence_rlx(), !dbg !242
  %15 = load ptr, ptr %2, align 4, !dbg !244
  %16 = getelementptr inbounds %struct.vmutex_t, ptr %15, i32 0, i32 1, !dbg !245
  call void @vatomic32_inc_rlx(ptr noundef %16), !dbg !246
  %17 = load ptr, ptr %2, align 4, !dbg !247
  %18 = getelementptr inbounds %struct.vmutex_t, ptr %17, i32 0, i32 0, !dbg !249
  %19 = call i32 @vatomic32_cmpxchg_rlx(ptr noundef %18, i32 noundef 1, i32 noundef 2), !dbg !250
  %20 = icmp ne i32 %19, 1, !dbg !251
  br i1 %20, label %21, label %22, !dbg !252

21:                                               ; preds = %14
  call void @vatomic_fence_rlx(), !dbg !253
  br label %22, !dbg !255

22:                                               ; preds = %21, %14
  %23 = load ptr, ptr %2, align 4, !dbg !256
  %24 = getelementptr inbounds %struct.vmutex_t, ptr %23, i32 0, i32 0, !dbg !257
  call void @vfutex_wait(ptr noundef %24, i32 noundef 2), !dbg !258
  %25 = load ptr, ptr %2, align 4, !dbg !259
  %26 = getelementptr inbounds %struct.vmutex_t, ptr %25, i32 0, i32 1, !dbg !260
  call void @vatomic32_dec_rlx(ptr noundef %26), !dbg !261
  br label %9, !dbg !237, !llvm.loop !262

27:                                               ; preds = %7, %9
  ret void, !dbg !264
}

; Function Attrs: noinline nounwind optnone
define dso_local void @release(i32 noundef %0) #0 !dbg !265 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !266, !DIExpression(), !267)
  br label %3, !dbg !268

3:                                                ; preds = %1
  br label %4, !dbg !269

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !271
  br label %6, !dbg !271

6:                                                ; preds = %4
  br label %7, !dbg !273

7:                                                ; preds = %6
  br label %8, !dbg !271

8:                                                ; preds = %7
  br label %9, !dbg !269

9:                                                ; preds = %8
  call void @vmutex_release(ptr noundef @lock), !dbg !275
  ret void, !dbg !276
}

; Function Attrs: noinline nounwind optnone
define internal void @vmutex_release(ptr noundef %0) #0 !dbg !277 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !278, !DIExpression(), !279)
    #dbg_declare(ptr %3, !280, !DIExpression(), !281)
  %4 = load ptr, ptr %2, align 4, !dbg !282
  %5 = getelementptr inbounds %struct.vmutex_t, ptr %4, i32 0, i32 0, !dbg !283
  %6 = call i32 @vatomic32_xchg_rel(ptr noundef %5, i32 noundef 0), !dbg !284
  store i32 %6, ptr %3, align 4, !dbg !281
  %7 = load ptr, ptr %2, align 4, !dbg !285
  %8 = getelementptr inbounds %struct.vmutex_t, ptr %7, i32 0, i32 1, !dbg !287
  %9 = call i32 @vatomic32_read_rlx(ptr noundef %8), !dbg !288
  %10 = icmp ugt i32 %9, 0, !dbg !289
  br i1 %10, label %14, label %11, !dbg !290

11:                                               ; preds = %1
  %12 = load i32, ptr %3, align 4, !dbg !291
  %13 = icmp ne i32 %12, 1, !dbg !292
  br i1 %13, label %14, label %17, !dbg !293

14:                                               ; preds = %11, %1
  %15 = load ptr, ptr %2, align 4, !dbg !294
  %16 = getelementptr inbounds %struct.vmutex_t, ptr %15, i32 0, i32 0, !dbg !296
  call void @vfutex_wake(ptr noundef %16, i32 noundef 1), !dbg !297
  br label %17, !dbg !298

17:                                               ; preds = %14, %11
  ret void, !dbg !299
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_cmpxchg_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !300 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !305, !DIExpression(), !306)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !307, !DIExpression(), !308)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !309, !DIExpression(), !310)
    #dbg_declare(ptr %7, !311, !DIExpression(), !312)
  %10 = load i32, ptr %5, align 4, !dbg !313
  store i32 %10, ptr %7, align 4, !dbg !312
  call void asm sideeffect "", "~{memory}"() #5, !dbg !314, !srcloc !315
  %11 = load ptr, ptr %4, align 4, !dbg !316
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !317
  %13 = load i32, ptr %6, align 4, !dbg !318
  store i32 %13, ptr %8, align 4, !dbg !319
  %14 = load i32, ptr %7, align 4, !dbg !319
  %15 = load i32, ptr %8, align 4, !dbg !319
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 acquire acquire, align 4, !dbg !319
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !319
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !319
  br i1 %18, label %20, label %19, !dbg !319

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !319
  br label %20, !dbg !319

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !319
  store i8 %21, ptr %9, align 1, !dbg !319
  %22 = load i8, ptr %9, align 1, !dbg !319
  %23 = trunc i8 %22 to i1, !dbg !319
  call void asm sideeffect "", "~{memory}"() #5, !dbg !320, !srcloc !321
  %24 = load i32, ptr %7, align 4, !dbg !322
  ret i32 %24, !dbg !323
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic_fence_rlx() #0 !dbg !324 {
  ret void, !dbg !325
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_inc_rlx(ptr noundef %0) #0 !dbg !326 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !330, !DIExpression(), !331)
  %3 = load ptr, ptr %2, align 4, !dbg !332
  %4 = call i32 @vatomic32_get_inc_rlx(ptr noundef %3), !dbg !333
  ret void, !dbg !334
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_cmpxchg_rlx(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !335 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !336, !DIExpression(), !337)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !338, !DIExpression(), !339)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !340, !DIExpression(), !341)
    #dbg_declare(ptr %7, !342, !DIExpression(), !343)
  %10 = load i32, ptr %5, align 4, !dbg !344
  store i32 %10, ptr %7, align 4, !dbg !343
  call void asm sideeffect "", "~{memory}"() #5, !dbg !345, !srcloc !346
  %11 = load ptr, ptr %4, align 4, !dbg !347
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !348
  %13 = load i32, ptr %6, align 4, !dbg !349
  store i32 %13, ptr %8, align 4, !dbg !350
  %14 = load i32, ptr %7, align 4, !dbg !350
  %15 = load i32, ptr %8, align 4, !dbg !350
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 monotonic monotonic, align 4, !dbg !350
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !350
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !350
  br i1 %18, label %20, label %19, !dbg !350

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !350
  br label %20, !dbg !350

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !350
  store i8 %21, ptr %9, align 1, !dbg !350
  %22 = load i8, ptr %9, align 1, !dbg !350
  %23 = trunc i8 %22 to i1, !dbg !350
  call void asm sideeffect "", "~{memory}"() #5, !dbg !351, !srcloc !352
  %24 = load i32, ptr %7, align 4, !dbg !353
  ret i32 %24, !dbg !354
}

; Function Attrs: noinline nounwind optnone
define internal void @vfutex_wait(ptr noundef %0, i32 noundef %1) #0 !dbg !355 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !358, !DIExpression(), !359)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !360, !DIExpression(), !361)
    #dbg_declare(ptr %5, !362, !DIExpression(), !363)
  %6 = call i32 @vatomic32_read_acq(ptr noundef @g_signal), !dbg !364
  store i32 %6, ptr %5, align 4, !dbg !363
  %7 = load ptr, ptr %3, align 4, !dbg !365
  %8 = call i32 @vatomic32_read_rlx(ptr noundef %7), !dbg !367
  %9 = load i32, ptr %4, align 4, !dbg !368
  %10 = icmp ne i32 %8, %9, !dbg !369
  br i1 %10, label %11, label %12, !dbg !370

11:                                               ; preds = %2
  br label %15, !dbg !371

12:                                               ; preds = %2
  %13 = load i32, ptr %5, align 4, !dbg !372
  %14 = call i32 @vatomic32_await_neq_rlx(ptr noundef @g_signal, i32 noundef %13), !dbg !373
  br label %15, !dbg !374

15:                                               ; preds = %12, %11
  ret void, !dbg !374
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_dec_rlx(ptr noundef %0) #0 !dbg !375 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !376, !DIExpression(), !377)
  %3 = load ptr, ptr %2, align 4, !dbg !378
  %4 = call i32 @vatomic32_get_dec_rlx(ptr noundef %3), !dbg !379
  ret void, !dbg !380
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_inc_rlx(ptr noundef %0) #0 !dbg !381 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !384, !DIExpression(), !385)
  %3 = load ptr, ptr %2, align 4, !dbg !386
  %4 = call i32 @vatomic32_get_add_rlx(ptr noundef %3, i32 noundef 1), !dbg !387
  ret i32 %4, !dbg !388
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_add_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !389 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !392, !DIExpression(), !393)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !394, !DIExpression(), !395)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !396, !srcloc !397
    #dbg_declare(ptr %5, !398, !DIExpression(), !399)
  %8 = load ptr, ptr %3, align 4, !dbg !400
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !401
  %10 = load i32, ptr %4, align 4, !dbg !402
  store i32 %10, ptr %6, align 4, !dbg !403
  %11 = load i32, ptr %6, align 4, !dbg !403
  %12 = atomicrmw add ptr %9, i32 %11 monotonic, align 4, !dbg !403
  store i32 %12, ptr %7, align 4, !dbg !403
  %13 = load i32, ptr %7, align 4, !dbg !403
  store i32 %13, ptr %5, align 4, !dbg !399
  call void asm sideeffect "", "~{memory}"() #5, !dbg !404, !srcloc !405
  %14 = load i32, ptr %5, align 4, !dbg !406
  ret i32 %14, !dbg !407
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !408 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !413, !DIExpression(), !414)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !415, !srcloc !416
    #dbg_declare(ptr %3, !417, !DIExpression(), !418)
  %5 = load ptr, ptr %2, align 4, !dbg !419
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !420
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !421
  store i32 %7, ptr %4, align 4, !dbg !421
  %8 = load i32, ptr %4, align 4, !dbg !421
  store i32 %8, ptr %3, align 4, !dbg !418
  call void asm sideeffect "", "~{memory}"() #5, !dbg !422, !srcloc !423
  %9 = load i32, ptr %3, align 4, !dbg !424
  ret i32 %9, !dbg !425
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !426 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !427, !DIExpression(), !428)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !429, !srcloc !430
    #dbg_declare(ptr %3, !431, !DIExpression(), !432)
  %5 = load ptr, ptr %2, align 4, !dbg !433
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !434
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !435
  store i32 %7, ptr %4, align 4, !dbg !435
  %8 = load i32, ptr %4, align 4, !dbg !435
  store i32 %8, ptr %3, align 4, !dbg !432
  call void asm sideeffect "", "~{memory}"() #5, !dbg !436, !srcloc !437
  %9 = load i32, ptr %3, align 4, !dbg !438
  ret i32 %9, !dbg !439
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_neq_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !440 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !443, !DIExpression(), !444)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !445, !DIExpression(), !446)
    #dbg_declare(ptr %5, !447, !DIExpression(), !448)
  store i32 0, ptr %5, align 4, !dbg !448
    #dbg_declare(ptr %6, !449, !DIExpression(), !451)
  store i32 0, ptr %6, align 4, !dbg !451
  br label %7, !dbg !451

7:                                                ; preds = %18, %2
  %8 = load ptr, ptr %3, align 4, !dbg !452
  %9 = call i32 @vatomic32_read_rlx(ptr noundef %8), !dbg !452
  store i32 %9, ptr %5, align 4, !dbg !452
  %10 = load i32, ptr %5, align 4, !dbg !452
  %11 = load i32, ptr %4, align 4, !dbg !452
  %12 = icmp eq i32 %10, %11, !dbg !452
  %13 = zext i1 %12 to i32, !dbg !452
  store i32 %13, ptr %6, align 4, !dbg !452
  %14 = load i32, ptr %6, align 4, !dbg !452
  %15 = icmp ne i32 %14, 0, !dbg !451
  br i1 %15, label %16, label %19, !dbg !451

16:                                               ; preds = %7
  br label %17, !dbg !454

17:                                               ; preds = %16
  br label %18, !dbg !456

18:                                               ; preds = %17
  br label %7, !dbg !452, !llvm.loop !458

19:                                               ; preds = %7
  %20 = load i32, ptr %5, align 4, !dbg !460
  ret i32 %20, !dbg !461
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_dec_rlx(ptr noundef %0) #0 !dbg !462 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !463, !DIExpression(), !464)
  %3 = load ptr, ptr %2, align 4, !dbg !465
  %4 = call i32 @vatomic32_get_sub_rlx(ptr noundef %3, i32 noundef 1), !dbg !466
  ret i32 %4, !dbg !467
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_sub_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !468 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !469, !DIExpression(), !470)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !471, !DIExpression(), !472)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !473, !srcloc !474
    #dbg_declare(ptr %5, !475, !DIExpression(), !476)
  %8 = load ptr, ptr %3, align 4, !dbg !477
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !478
  %10 = load i32, ptr %4, align 4, !dbg !479
  store i32 %10, ptr %6, align 4, !dbg !480
  %11 = load i32, ptr %6, align 4, !dbg !480
  %12 = atomicrmw sub ptr %9, i32 %11 monotonic, align 4, !dbg !480
  store i32 %12, ptr %7, align 4, !dbg !480
  %13 = load i32, ptr %7, align 4, !dbg !480
  store i32 %13, ptr %5, align 4, !dbg !476
  call void asm sideeffect "", "~{memory}"() #5, !dbg !481, !srcloc !482
  %14 = load i32, ptr %5, align 4, !dbg !483
  ret i32 %14, !dbg !484
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_xchg_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !485 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !486, !DIExpression(), !487)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !488, !DIExpression(), !489)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !490, !srcloc !491
    #dbg_declare(ptr %5, !492, !DIExpression(), !493)
  %8 = load ptr, ptr %3, align 4, !dbg !494
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !495
  %10 = load i32, ptr %4, align 4, !dbg !496
  store i32 %10, ptr %6, align 4, !dbg !497
  %11 = load i32, ptr %6, align 4, !dbg !497
  %12 = atomicrmw xchg ptr %9, i32 %11 release, align 4, !dbg !497
  store i32 %12, ptr %7, align 4, !dbg !497
  %13 = load i32, ptr %7, align 4, !dbg !497
  store i32 %13, ptr %5, align 4, !dbg !493
  call void asm sideeffect "", "~{memory}"() #5, !dbg !498, !srcloc !499
  %14 = load i32, ptr %5, align 4, !dbg !500
  ret i32 %14, !dbg !501
}

; Function Attrs: noinline nounwind optnone
define internal void @vfutex_wake(ptr noundef %0, i32 noundef %1) #0 !dbg !502 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !503, !DIExpression(), !504)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !505, !DIExpression(), !506)
  br label %5, !dbg !507

5:                                                ; preds = %2
  br label %6, !dbg !508

6:                                                ; preds = %5
  %7 = load ptr, ptr %3, align 4, !dbg !510
  br label %8, !dbg !510

8:                                                ; preds = %6
  %9 = load i32, ptr %4, align 4, !dbg !512
  br label %10, !dbg !512

10:                                               ; preds = %8
  br label %11, !dbg !514

11:                                               ; preds = %10
  br label %12, !dbg !512

12:                                               ; preds = %11
  br label %13, !dbg !510

13:                                               ; preds = %12
  br label %14, !dbg !508

14:                                               ; preds = %13
  call void @vatomic32_inc_rel(ptr noundef @g_signal), !dbg !516
  ret void, !dbg !517
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_inc_rel(ptr noundef %0) #0 !dbg !518 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !519, !DIExpression(), !520)
  %3 = load ptr, ptr %2, align 4, !dbg !521
  %4 = call i32 @vatomic32_get_inc_rel(ptr noundef %3), !dbg !522
  ret void, !dbg !523
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_inc_rel(ptr noundef %0) #0 !dbg !524 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !525, !DIExpression(), !526)
  %3 = load ptr, ptr %2, align 4, !dbg !527
  %4 = call i32 @vatomic32_get_add_rel(ptr noundef %3, i32 noundef 1), !dbg !528
  ret i32 %4, !dbg !529
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_add_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !530 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !531, !DIExpression(), !532)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !533, !DIExpression(), !534)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !535, !srcloc !536
    #dbg_declare(ptr %5, !537, !DIExpression(), !538)
  %8 = load ptr, ptr %3, align 4, !dbg !539
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !540
  %10 = load i32, ptr %4, align 4, !dbg !541
  store i32 %10, ptr %6, align 4, !dbg !542
  %11 = load i32, ptr %6, align 4, !dbg !542
  %12 = atomicrmw add ptr %9, i32 %11 release, align 4, !dbg !542
  store i32 %12, ptr %7, align 4, !dbg !542
  %13 = load i32, ptr %7, align 4, !dbg !542
  store i32 %13, ptr %5, align 4, !dbg !538
  call void asm sideeffect "", "~{memory}"() #5, !dbg !543, !srcloc !544
  %14 = load i32, ptr %5, align 4, !dbg !545
  ret i32 %14, !dbg !546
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
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !19, line: 105, type: !11, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !16, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/verify/thread/mutex_musl.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "66c5005b48db13db1039e73f8f6a0aa0")
!4 = !{!5, !6, !11}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 45, baseType: !8)
!7 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !9, line: 85, baseType: !10)
!9 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!10 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 43, baseType: !12)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !13, line: 26, baseType: !14)
!13 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !15, line: 42, baseType: !10)
!15 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!16 = !{!17, !24, !29, !33, !38, !0, !52, !54}
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !19, line: 117, type: !20, isLocal: true, isDefinition: true)
!19 = !DIFile(filename: "libvsync/test/include/test/boilerplate/lock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "626073edf362a45241492ee04d206b12")
!20 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 136, elements: !22)
!21 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!22 = !{!23}
!23 = !DISubrange(count: 17)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !19, line: 117, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 408, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 51)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !19, line: 117, type: !31, isLocal: true, isDefinition: true)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 136, elements: !22)
!32 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !21)
!33 = !DIGlobalVariableExpression(var: !34, expr: !DIExpression())
!34 = distinct !DIGlobalVariable(scope: null, file: !19, line: 118, type: !35, isLocal: true, isDefinition: true)
!35 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 176, elements: !36)
!36 = !{!37}
!37 = !DISubrange(count: 22)
!38 = !DIGlobalVariableExpression(var: !39, expr: !DIExpression())
!39 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !40, line: 15, type: !41, isLocal: false, isDefinition: true)
!40 = !DIFile(filename: "libvsync/verify/thread/mutex_musl.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "66c5005b48db13db1039e73f8f6a0aa0")
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "vmutex_t", file: !42, line: 46, baseType: !43)
!42 = !DIFile(filename: "libvsync/include/vsync/thread/mutex/musl.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "86515bc023008dcec5141b0fa5ca326e")
!43 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !42, line: 43, size: 64, elements: !44)
!44 = !{!45, !51}
!45 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !43, file: !42, line: 44, baseType: !46, size: 32, align: 32)
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !47, line: 35, baseType: !48)
!47 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!48 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !47, line: 33, size: 32, align: 32, elements: !49)
!49 = !{!50}
!50 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !48, file: !47, line: 34, baseType: !11, size: 32)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "waiters", scope: !43, file: !42, line: 45, baseType: !46, size: 32, align: 32, offset: 32)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !19, line: 106, type: !11, isLocal: true, isDefinition: true)
!54 = !DIGlobalVariableExpression(var: !55, expr: !DIExpression())
!55 = distinct !DIGlobalVariable(name: "g_signal", scope: !2, file: !56, line: 21, type: !46, isLocal: true, isDefinition: true)
!56 = !DIFile(filename: "libvsync/include/vsync/thread/internal/futex_mock_safety.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "d683ad2e45b1b0d8213e213f2a464d8b")
!57 = !{i32 7, !"Dwarf Version", i32 5}
!58 = !{i32 2, !"Debug Info Version", i32 3}
!59 = !{i32 1, !"wchar_size", i32 4}
!60 = !{i32 1, !"min_enum_size", i32 4}
!61 = !{i32 8, !"PIC Level", i32 2}
!62 = !{i32 7, !"PIE Level", i32 2}
!63 = !{i32 7, !"frame-pointer", i32 2}
!64 = !{!"Debian clang version 19.1.7 (3+b1)"}
!65 = distinct !DISubprogram(name: "init", scope: !19, file: !19, line: 73, type: !66, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!66 = !DISubroutineType(types: !67)
!67 = !{null}
!68 = !DILocation(line: 75, column: 1, scope: !65)
!69 = distinct !DISubprogram(name: "post", scope: !19, file: !19, line: 82, type: !66, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!70 = !DILocation(line: 84, column: 1, scope: !69)
!71 = distinct !DISubprogram(name: "fini", scope: !19, file: !19, line: 91, type: !66, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!72 = !DILocation(line: 93, column: 1, scope: !71)
!73 = distinct !DISubprogram(name: "cs", scope: !19, file: !19, line: 109, type: !66, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!74 = !DILocation(line: 111, column: 11, scope: !73)
!75 = !DILocation(line: 112, column: 11, scope: !73)
!76 = !DILocation(line: 113, column: 1, scope: !73)
!77 = distinct !DISubprogram(name: "check", scope: !19, file: !19, line: 115, type: !66, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!78 = !DILocation(line: 117, column: 5, scope: !79)
!79 = distinct !DILexicalBlock(scope: !80, file: !19, line: 117, column: 5)
!80 = distinct !DILexicalBlock(scope: !77, file: !19, line: 117, column: 5)
!81 = !DILocation(line: 117, column: 5, scope: !80)
!82 = !DILocation(line: 118, column: 5, scope: !83)
!83 = distinct !DILexicalBlock(scope: !84, file: !19, line: 118, column: 5)
!84 = distinct !DILexicalBlock(scope: !77, file: !19, line: 118, column: 5)
!85 = !DILocation(line: 118, column: 5, scope: !84)
!86 = !DILocation(line: 119, column: 1, scope: !77)
!87 = distinct !DISubprogram(name: "main", scope: !19, file: !19, line: 145, type: !88, scopeLine: 146, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !91)
!88 = !DISubroutineType(types: !89)
!89 = !{!90}
!90 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!91 = !{}
!92 = !DILocalVariable(name: "t", scope: !87, file: !19, line: 147, type: !93)
!93 = !DICompositeType(tag: DW_TAG_array_type, baseType: !94, size: 64, elements: !97)
!94 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !95, line: 27, baseType: !96)
!95 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!96 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!97 = !{!98}
!98 = !DISubrange(count: 2)
!99 = !DILocation(line: 147, column: 15, scope: !87)
!100 = !DILocation(line: 154, column: 5, scope: !87)
!101 = !DILocalVariable(name: "i", scope: !102, file: !19, line: 156, type: !6)
!102 = distinct !DILexicalBlock(scope: !87, file: !19, line: 156, column: 5)
!103 = !DILocation(line: 156, column: 21, scope: !102)
!104 = !DILocation(line: 156, column: 10, scope: !102)
!105 = !DILocation(line: 156, column: 28, scope: !106)
!106 = distinct !DILexicalBlock(scope: !102, file: !19, line: 156, column: 5)
!107 = !DILocation(line: 156, column: 30, scope: !106)
!108 = !DILocation(line: 156, column: 5, scope: !102)
!109 = !DILocation(line: 157, column: 33, scope: !110)
!110 = distinct !DILexicalBlock(scope: !106, file: !19, line: 156, column: 47)
!111 = !DILocation(line: 157, column: 31, scope: !110)
!112 = !DILocation(line: 157, column: 53, scope: !110)
!113 = !DILocation(line: 157, column: 45, scope: !110)
!114 = !DILocation(line: 157, column: 15, scope: !110)
!115 = !DILocation(line: 158, column: 5, scope: !110)
!116 = !DILocation(line: 156, column: 43, scope: !106)
!117 = !DILocation(line: 156, column: 5, scope: !106)
!118 = distinct !{!118, !108, !119, !120}
!119 = !DILocation(line: 158, column: 5, scope: !102)
!120 = !{!"llvm.loop.mustprogress"}
!121 = !DILocation(line: 160, column: 5, scope: !87)
!122 = !DILocalVariable(name: "i", scope: !123, file: !19, line: 162, type: !6)
!123 = distinct !DILexicalBlock(scope: !87, file: !19, line: 162, column: 5)
!124 = !DILocation(line: 162, column: 21, scope: !123)
!125 = !DILocation(line: 162, column: 10, scope: !123)
!126 = !DILocation(line: 162, column: 28, scope: !127)
!127 = distinct !DILexicalBlock(scope: !123, file: !19, line: 162, column: 5)
!128 = !DILocation(line: 162, column: 30, scope: !127)
!129 = !DILocation(line: 162, column: 5, scope: !123)
!130 = !DILocation(line: 163, column: 30, scope: !131)
!131 = distinct !DILexicalBlock(scope: !127, file: !19, line: 162, column: 47)
!132 = !DILocation(line: 163, column: 28, scope: !131)
!133 = !DILocation(line: 163, column: 15, scope: !131)
!134 = !DILocation(line: 164, column: 5, scope: !131)
!135 = !DILocation(line: 162, column: 43, scope: !127)
!136 = !DILocation(line: 162, column: 5, scope: !127)
!137 = distinct !{!137, !129, !138, !120}
!138 = !DILocation(line: 164, column: 5, scope: !123)
!139 = !DILocation(line: 171, column: 5, scope: !87)
!140 = !DILocation(line: 172, column: 5, scope: !87)
!141 = !DILocation(line: 174, column: 5, scope: !87)
!142 = distinct !DISubprogram(name: "run", scope: !19, file: !19, line: 123, type: !143, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!143 = !DISubroutineType(types: !144)
!144 = !{!5, !5}
!145 = !DILocalVariable(name: "arg", arg: 1, scope: !142, file: !19, line: 123, type: !5)
!146 = !DILocation(line: 123, column: 11, scope: !142)
!147 = !DILocalVariable(name: "tid", scope: !142, file: !19, line: 125, type: !11)
!148 = !DILocation(line: 125, column: 15, scope: !142)
!149 = !DILocation(line: 125, column: 33, scope: !142)
!150 = !DILocation(line: 125, column: 21, scope: !142)
!151 = !DILocalVariable(name: "i", scope: !152, file: !19, line: 129, type: !90)
!152 = distinct !DILexicalBlock(scope: !142, file: !19, line: 129, column: 5)
!153 = !DILocation(line: 129, column: 14, scope: !152)
!154 = !DILocation(line: 129, column: 10, scope: !152)
!155 = !DILocation(line: 129, column: 21, scope: !156)
!156 = distinct !DILexicalBlock(scope: !152, file: !19, line: 129, column: 5)
!157 = !DILocation(line: 129, column: 23, scope: !156)
!158 = !DILocation(line: 129, column: 28, scope: !156)
!159 = !DILocation(line: 129, column: 31, scope: !156)
!160 = !DILocation(line: 0, scope: !156)
!161 = !DILocation(line: 129, column: 5, scope: !152)
!162 = !DILocalVariable(name: "j", scope: !163, file: !19, line: 133, type: !90)
!163 = distinct !DILexicalBlock(scope: !164, file: !19, line: 133, column: 9)
!164 = distinct !DILexicalBlock(scope: !156, file: !19, line: 129, column: 63)
!165 = !DILocation(line: 133, column: 18, scope: !163)
!166 = !DILocation(line: 133, column: 14, scope: !163)
!167 = !DILocation(line: 133, column: 25, scope: !168)
!168 = distinct !DILexicalBlock(scope: !163, file: !19, line: 133, column: 9)
!169 = !DILocation(line: 133, column: 27, scope: !168)
!170 = !DILocation(line: 133, column: 32, scope: !168)
!171 = !DILocation(line: 133, column: 35, scope: !168)
!172 = !DILocation(line: 0, scope: !168)
!173 = !DILocation(line: 133, column: 9, scope: !163)
!174 = !DILocation(line: 134, column: 21, scope: !175)
!175 = distinct !DILexicalBlock(scope: !168, file: !19, line: 133, column: 67)
!176 = !DILocation(line: 134, column: 13, scope: !175)
!177 = !DILocation(line: 135, column: 13, scope: !175)
!178 = !DILocation(line: 136, column: 9, scope: !175)
!179 = !DILocation(line: 133, column: 63, scope: !168)
!180 = !DILocation(line: 133, column: 9, scope: !168)
!181 = distinct !{!181, !173, !182, !120}
!182 = !DILocation(line: 136, column: 9, scope: !163)
!183 = !DILocalVariable(name: "j", scope: !184, file: !19, line: 137, type: !90)
!184 = distinct !DILexicalBlock(scope: !164, file: !19, line: 137, column: 9)
!185 = !DILocation(line: 137, column: 18, scope: !184)
!186 = !DILocation(line: 137, column: 14, scope: !184)
!187 = !DILocation(line: 137, column: 25, scope: !188)
!188 = distinct !DILexicalBlock(scope: !184, file: !19, line: 137, column: 9)
!189 = !DILocation(line: 137, column: 27, scope: !188)
!190 = !DILocation(line: 137, column: 32, scope: !188)
!191 = !DILocation(line: 137, column: 35, scope: !188)
!192 = !DILocation(line: 0, scope: !188)
!193 = !DILocation(line: 137, column: 9, scope: !184)
!194 = !DILocation(line: 138, column: 21, scope: !195)
!195 = distinct !DILexicalBlock(scope: !188, file: !19, line: 137, column: 67)
!196 = !DILocation(line: 138, column: 13, scope: !195)
!197 = !DILocation(line: 139, column: 9, scope: !195)
!198 = !DILocation(line: 137, column: 63, scope: !188)
!199 = !DILocation(line: 137, column: 9, scope: !188)
!200 = distinct !{!200, !193, !201, !120}
!201 = !DILocation(line: 139, column: 9, scope: !184)
!202 = !DILocation(line: 140, column: 5, scope: !164)
!203 = !DILocation(line: 129, column: 59, scope: !156)
!204 = !DILocation(line: 129, column: 5, scope: !156)
!205 = distinct !{!205, !161, !206, !120}
!206 = !DILocation(line: 140, column: 5, scope: !152)
!207 = !DILocation(line: 141, column: 5, scope: !142)
!208 = distinct !DISubprogram(name: "acquire", scope: !40, file: !40, line: 18, type: !209, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !91)
!209 = !DISubroutineType(types: !210)
!210 = !{null, !11}
!211 = !DILocalVariable(name: "tid", arg: 1, scope: !208, file: !40, line: 18, type: !11)
!212 = !DILocation(line: 18, column: 19, scope: !208)
!213 = !DILocation(line: 20, column: 5, scope: !208)
!214 = !DILocation(line: 20, column: 5, scope: !215)
!215 = distinct !DILexicalBlock(scope: !208, file: !40, line: 20, column: 5)
!216 = !DILocation(line: 20, column: 5, scope: !217)
!217 = distinct !DILexicalBlock(scope: !215, file: !40, line: 20, column: 5)
!218 = !DILocation(line: 20, column: 5, scope: !219)
!219 = distinct !DILexicalBlock(scope: !217, file: !40, line: 20, column: 5)
!220 = !DILocation(line: 21, column: 5, scope: !208)
!221 = !DILocation(line: 22, column: 1, scope: !208)
!222 = distinct !DISubprogram(name: "vmutex_acquire", scope: !42, file: !42, line: 65, type: !223, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!223 = !DISubroutineType(types: !224)
!224 = !{null, !225}
!225 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !41, size: 32)
!226 = !DILocalVariable(name: "m", arg: 1, scope: !222, file: !42, line: 65, type: !225)
!227 = !DILocation(line: 65, column: 26, scope: !222)
!228 = !DILocation(line: 67, column: 32, scope: !229)
!229 = distinct !DILexicalBlock(scope: !222, file: !42, line: 67, column: 9)
!230 = !DILocation(line: 67, column: 35, scope: !229)
!231 = !DILocation(line: 67, column: 9, scope: !229)
!232 = !DILocation(line: 67, column: 49, scope: !229)
!233 = !DILocation(line: 67, column: 9, scope: !222)
!234 = !DILocation(line: 68, column: 9, scope: !235)
!235 = distinct !DILexicalBlock(scope: !229, file: !42, line: 67, column: 56)
!236 = !DILocation(line: 70, column: 5, scope: !222)
!237 = !DILocation(line: 80, column: 5, scope: !222)
!238 = !DILocation(line: 80, column: 35, scope: !222)
!239 = !DILocation(line: 80, column: 38, scope: !222)
!240 = !DILocation(line: 80, column: 12, scope: !222)
!241 = !DILocation(line: 80, column: 52, scope: !222)
!242 = !DILocation(line: 81, column: 9, scope: !243)
!243 = distinct !DILexicalBlock(scope: !222, file: !42, line: 80, column: 59)
!244 = !DILocation(line: 82, column: 28, scope: !243)
!245 = !DILocation(line: 82, column: 31, scope: !243)
!246 = !DILocation(line: 82, column: 9, scope: !243)
!247 = !DILocation(line: 83, column: 36, scope: !248)
!248 = distinct !DILexicalBlock(scope: !243, file: !42, line: 83, column: 13)
!249 = !DILocation(line: 83, column: 39, scope: !248)
!250 = !DILocation(line: 83, column: 13, scope: !248)
!251 = !DILocation(line: 83, column: 53, scope: !248)
!252 = !DILocation(line: 83, column: 13, scope: !243)
!253 = !DILocation(line: 84, column: 13, scope: !254)
!254 = distinct !DILexicalBlock(scope: !248, file: !42, line: 83, column: 60)
!255 = !DILocation(line: 85, column: 9, scope: !254)
!256 = !DILocation(line: 86, column: 22, scope: !243)
!257 = !DILocation(line: 86, column: 25, scope: !243)
!258 = !DILocation(line: 86, column: 9, scope: !243)
!259 = !DILocation(line: 87, column: 28, scope: !243)
!260 = !DILocation(line: 87, column: 31, scope: !243)
!261 = !DILocation(line: 87, column: 9, scope: !243)
!262 = distinct !{!262, !237, !263, !120}
!263 = !DILocation(line: 88, column: 5, scope: !222)
!264 = !DILocation(line: 89, column: 1, scope: !222)
!265 = distinct !DISubprogram(name: "release", scope: !40, file: !40, line: 25, type: !209, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !91)
!266 = !DILocalVariable(name: "tid", arg: 1, scope: !265, file: !40, line: 25, type: !11)
!267 = !DILocation(line: 25, column: 19, scope: !265)
!268 = !DILocation(line: 27, column: 5, scope: !265)
!269 = !DILocation(line: 27, column: 5, scope: !270)
!270 = distinct !DILexicalBlock(scope: !265, file: !40, line: 27, column: 5)
!271 = !DILocation(line: 27, column: 5, scope: !272)
!272 = distinct !DILexicalBlock(scope: !270, file: !40, line: 27, column: 5)
!273 = !DILocation(line: 27, column: 5, scope: !274)
!274 = distinct !DILexicalBlock(scope: !272, file: !40, line: 27, column: 5)
!275 = !DILocation(line: 28, column: 5, scope: !265)
!276 = !DILocation(line: 29, column: 1, scope: !265)
!277 = distinct !DISubprogram(name: "vmutex_release", scope: !42, file: !42, line: 96, type: !223, scopeLine: 97, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!278 = !DILocalVariable(name: "m", arg: 1, scope: !277, file: !42, line: 96, type: !225)
!279 = !DILocation(line: 96, column: 26, scope: !277)
!280 = !DILocalVariable(name: "old", scope: !277, file: !42, line: 98, type: !11)
!281 = !DILocation(line: 98, column: 15, scope: !277)
!282 = !DILocation(line: 98, column: 41, scope: !277)
!283 = !DILocation(line: 98, column: 44, scope: !277)
!284 = !DILocation(line: 98, column: 21, scope: !277)
!285 = !DILocation(line: 99, column: 29, scope: !286)
!286 = distinct !DILexicalBlock(scope: !277, file: !42, line: 99, column: 9)
!287 = !DILocation(line: 99, column: 32, scope: !286)
!288 = !DILocation(line: 99, column: 9, scope: !286)
!289 = !DILocation(line: 99, column: 41, scope: !286)
!290 = !DILocation(line: 99, column: 46, scope: !286)
!291 = !DILocation(line: 99, column: 49, scope: !286)
!292 = !DILocation(line: 99, column: 53, scope: !286)
!293 = !DILocation(line: 99, column: 9, scope: !277)
!294 = !DILocation(line: 100, column: 22, scope: !295)
!295 = distinct !DILexicalBlock(scope: !286, file: !42, line: 99, column: 60)
!296 = !DILocation(line: 100, column: 25, scope: !295)
!297 = !DILocation(line: 100, column: 9, scope: !295)
!298 = !DILocation(line: 101, column: 5, scope: !295)
!299 = !DILocation(line: 102, column: 1, scope: !277)
!300 = distinct !DISubprogram(name: "vatomic32_cmpxchg_acq", scope: !301, file: !301, line: 1083, type: !302, scopeLine: 1084, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!301 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0c3ec6df2f26018f35fe6ca81ab8f3c9")
!302 = !DISubroutineType(types: !303)
!303 = !{!11, !304, !11, !11}
!304 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 32)
!305 = !DILocalVariable(name: "a", arg: 1, scope: !300, file: !301, line: 1083, type: !304)
!306 = !DILocation(line: 1083, column: 36, scope: !300)
!307 = !DILocalVariable(name: "e", arg: 2, scope: !300, file: !301, line: 1083, type: !11)
!308 = !DILocation(line: 1083, column: 49, scope: !300)
!309 = !DILocalVariable(name: "v", arg: 3, scope: !300, file: !301, line: 1083, type: !11)
!310 = !DILocation(line: 1083, column: 62, scope: !300)
!311 = !DILocalVariable(name: "exp", scope: !300, file: !301, line: 1085, type: !11)
!312 = !DILocation(line: 1085, column: 15, scope: !300)
!313 = !DILocation(line: 1085, column: 32, scope: !300)
!314 = !DILocation(line: 1086, column: 5, scope: !300)
!315 = !{i64 2147950499}
!316 = !DILocation(line: 1087, column: 34, scope: !300)
!317 = !DILocation(line: 1087, column: 37, scope: !300)
!318 = !DILocation(line: 1087, column: 58, scope: !300)
!319 = !DILocation(line: 1087, column: 5, scope: !300)
!320 = !DILocation(line: 1089, column: 5, scope: !300)
!321 = !{i64 2147950541}
!322 = !DILocation(line: 1090, column: 12, scope: !300)
!323 = !DILocation(line: 1090, column: 5, scope: !300)
!324 = distinct !DISubprogram(name: "vatomic_fence_rlx", scope: !301, file: !301, line: 64, type: !66, scopeLine: 65, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!325 = !DILocation(line: 69, column: 1, scope: !324)
!326 = distinct !DISubprogram(name: "vatomic32_inc_rlx", scope: !327, file: !327, line: 2957, type: !328, scopeLine: 2958, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!327 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!328 = !DISubroutineType(types: !329)
!329 = !{null, !304}
!330 = !DILocalVariable(name: "a", arg: 1, scope: !326, file: !327, line: 2957, type: !304)
!331 = !DILocation(line: 2957, column: 32, scope: !326)
!332 = !DILocation(line: 2959, column: 33, scope: !326)
!333 = !DILocation(line: 2959, column: 11, scope: !326)
!334 = !DILocation(line: 2960, column: 1, scope: !326)
!335 = distinct !DISubprogram(name: "vatomic32_cmpxchg_rlx", scope: !301, file: !301, line: 1115, type: !302, scopeLine: 1116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!336 = !DILocalVariable(name: "a", arg: 1, scope: !335, file: !301, line: 1115, type: !304)
!337 = !DILocation(line: 1115, column: 36, scope: !335)
!338 = !DILocalVariable(name: "e", arg: 2, scope: !335, file: !301, line: 1115, type: !11)
!339 = !DILocation(line: 1115, column: 49, scope: !335)
!340 = !DILocalVariable(name: "v", arg: 3, scope: !335, file: !301, line: 1115, type: !11)
!341 = !DILocation(line: 1115, column: 62, scope: !335)
!342 = !DILocalVariable(name: "exp", scope: !335, file: !301, line: 1117, type: !11)
!343 = !DILocation(line: 1117, column: 15, scope: !335)
!344 = !DILocation(line: 1117, column: 32, scope: !335)
!345 = !DILocation(line: 1118, column: 5, scope: !335)
!346 = !{i64 2147950659}
!347 = !DILocation(line: 1119, column: 34, scope: !335)
!348 = !DILocation(line: 1119, column: 37, scope: !335)
!349 = !DILocation(line: 1119, column: 58, scope: !335)
!350 = !DILocation(line: 1119, column: 5, scope: !335)
!351 = !DILocation(line: 1121, column: 5, scope: !335)
!352 = !{i64 2147950701}
!353 = !DILocation(line: 1122, column: 12, scope: !335)
!354 = !DILocation(line: 1122, column: 5, scope: !335)
!355 = distinct !DISubprogram(name: "vfutex_wait", scope: !56, file: !56, line: 24, type: !356, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!356 = !DISubroutineType(types: !357)
!357 = !{null, !304, !11}
!358 = !DILocalVariable(name: "m", arg: 1, scope: !355, file: !56, line: 24, type: !304)
!359 = !DILocation(line: 24, column: 26, scope: !355)
!360 = !DILocalVariable(name: "v", arg: 2, scope: !355, file: !56, line: 24, type: !11)
!361 = !DILocation(line: 24, column: 39, scope: !355)
!362 = !DILocalVariable(name: "s", scope: !355, file: !56, line: 26, type: !11)
!363 = !DILocation(line: 26, column: 15, scope: !355)
!364 = !DILocation(line: 26, column: 19, scope: !355)
!365 = !DILocation(line: 27, column: 28, scope: !366)
!366 = distinct !DILexicalBlock(scope: !355, file: !56, line: 27, column: 9)
!367 = !DILocation(line: 27, column: 9, scope: !366)
!368 = !DILocation(line: 27, column: 34, scope: !366)
!369 = !DILocation(line: 27, column: 31, scope: !366)
!370 = !DILocation(line: 27, column: 9, scope: !355)
!371 = !DILocation(line: 28, column: 9, scope: !366)
!372 = !DILocation(line: 29, column: 40, scope: !355)
!373 = !DILocation(line: 29, column: 5, scope: !355)
!374 = !DILocation(line: 30, column: 1, scope: !355)
!375 = distinct !DISubprogram(name: "vatomic32_dec_rlx", scope: !327, file: !327, line: 4065, type: !328, scopeLine: 4066, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!376 = !DILocalVariable(name: "a", arg: 1, scope: !375, file: !327, line: 4065, type: !304)
!377 = !DILocation(line: 4065, column: 32, scope: !375)
!378 = !DILocation(line: 4067, column: 33, scope: !375)
!379 = !DILocation(line: 4067, column: 11, scope: !375)
!380 = !DILocation(line: 4068, column: 1, scope: !375)
!381 = distinct !DISubprogram(name: "vatomic32_get_inc_rlx", scope: !327, file: !327, line: 2517, type: !382, scopeLine: 2518, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!382 = !DISubroutineType(types: !383)
!383 = !{!11, !304}
!384 = !DILocalVariable(name: "a", arg: 1, scope: !381, file: !327, line: 2517, type: !304)
!385 = !DILocation(line: 2517, column: 36, scope: !381)
!386 = !DILocation(line: 2519, column: 34, scope: !381)
!387 = !DILocation(line: 2519, column: 12, scope: !381)
!388 = !DILocation(line: 2519, column: 5, scope: !381)
!389 = distinct !DISubprogram(name: "vatomic32_get_add_rlx", scope: !301, file: !301, line: 2393, type: !390, scopeLine: 2394, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!390 = !DISubroutineType(types: !391)
!391 = !{!11, !304, !11}
!392 = !DILocalVariable(name: "a", arg: 1, scope: !389, file: !301, line: 2393, type: !304)
!393 = !DILocation(line: 2393, column: 36, scope: !389)
!394 = !DILocalVariable(name: "v", arg: 2, scope: !389, file: !301, line: 2393, type: !11)
!395 = !DILocation(line: 2393, column: 49, scope: !389)
!396 = !DILocation(line: 2395, column: 5, scope: !389)
!397 = !{i64 2147957237}
!398 = !DILocalVariable(name: "tmp", scope: !389, file: !301, line: 2396, type: !11)
!399 = !DILocation(line: 2396, column: 15, scope: !389)
!400 = !DILocation(line: 2396, column: 52, scope: !389)
!401 = !DILocation(line: 2396, column: 55, scope: !389)
!402 = !DILocation(line: 2396, column: 59, scope: !389)
!403 = !DILocation(line: 2396, column: 32, scope: !389)
!404 = !DILocation(line: 2397, column: 5, scope: !389)
!405 = !{i64 2147957277}
!406 = !DILocation(line: 2398, column: 12, scope: !389)
!407 = !DILocation(line: 2398, column: 5, scope: !389)
!408 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !301, file: !301, line: 179, type: !409, scopeLine: 180, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!409 = !DISubroutineType(types: !410)
!410 = !{!11, !411}
!411 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !412, size: 32)
!412 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !46)
!413 = !DILocalVariable(name: "a", arg: 1, scope: !408, file: !301, line: 179, type: !411)
!414 = !DILocation(line: 179, column: 39, scope: !408)
!415 = !DILocation(line: 181, column: 5, scope: !408)
!416 = !{i64 2147945645}
!417 = !DILocalVariable(name: "tmp", scope: !408, file: !301, line: 182, type: !11)
!418 = !DILocation(line: 182, column: 15, scope: !408)
!419 = !DILocation(line: 182, column: 49, scope: !408)
!420 = !DILocation(line: 182, column: 52, scope: !408)
!421 = !DILocation(line: 182, column: 32, scope: !408)
!422 = !DILocation(line: 183, column: 5, scope: !408)
!423 = !{i64 2147945685}
!424 = !DILocation(line: 184, column: 12, scope: !408)
!425 = !DILocation(line: 184, column: 5, scope: !408)
!426 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !301, file: !301, line: 193, type: !409, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!427 = !DILocalVariable(name: "a", arg: 1, scope: !426, file: !301, line: 193, type: !411)
!428 = !DILocation(line: 193, column: 39, scope: !426)
!429 = !DILocation(line: 195, column: 5, scope: !426)
!430 = !{i64 2147945723}
!431 = !DILocalVariable(name: "tmp", scope: !426, file: !301, line: 196, type: !11)
!432 = !DILocation(line: 196, column: 15, scope: !426)
!433 = !DILocation(line: 196, column: 49, scope: !426)
!434 = !DILocation(line: 196, column: 52, scope: !426)
!435 = !DILocation(line: 196, column: 32, scope: !426)
!436 = !DILocation(line: 197, column: 5, scope: !426)
!437 = !{i64 2147945763}
!438 = !DILocation(line: 198, column: 12, scope: !426)
!439 = !DILocation(line: 198, column: 5, scope: !426)
!440 = distinct !DISubprogram(name: "vatomic32_await_neq_rlx", scope: !327, file: !327, line: 4268, type: !441, scopeLine: 4269, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!441 = !DISubroutineType(types: !442)
!442 = !{!11, !411, !11}
!443 = !DILocalVariable(name: "a", arg: 1, scope: !440, file: !327, line: 4268, type: !411)
!444 = !DILocation(line: 4268, column: 44, scope: !440)
!445 = !DILocalVariable(name: "c", arg: 2, scope: !440, file: !327, line: 4268, type: !11)
!446 = !DILocation(line: 4268, column: 57, scope: !440)
!447 = !DILocalVariable(name: "cur", scope: !440, file: !327, line: 4270, type: !11)
!448 = !DILocation(line: 4270, column: 15, scope: !440)
!449 = !DILocalVariable(name: "tmp", scope: !450, file: !327, line: 4271, type: !90)
!450 = distinct !DILexicalBlock(scope: !440, file: !327, line: 4271, column: 5)
!451 = !DILocation(line: 4271, column: 5, scope: !450)
!452 = !DILocation(line: 4271, column: 5, scope: !453)
!453 = distinct !DILexicalBlock(scope: !450, file: !327, line: 4271, column: 5)
!454 = !DILocation(line: 4272, column: 9, scope: !455)
!455 = distinct !DILexicalBlock(scope: !453, file: !327, line: 4271, column: 59)
!456 = !DILocation(line: 4272, column: 9, scope: !457)
!457 = distinct !DILexicalBlock(scope: !455, file: !327, line: 4272, column: 9)
!458 = distinct !{!458, !451, !459, !120}
!459 = !DILocation(line: 4273, column: 5, scope: !450)
!460 = !DILocation(line: 4274, column: 12, scope: !440)
!461 = !DILocation(line: 4274, column: 5, scope: !440)
!462 = distinct !DISubprogram(name: "vatomic32_get_dec_rlx", scope: !327, file: !327, line: 3625, type: !382, scopeLine: 3626, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!463 = !DILocalVariable(name: "a", arg: 1, scope: !462, file: !327, line: 3625, type: !304)
!464 = !DILocation(line: 3625, column: 36, scope: !462)
!465 = !DILocation(line: 3627, column: 34, scope: !462)
!466 = !DILocation(line: 3627, column: 12, scope: !462)
!467 = !DILocation(line: 3627, column: 5, scope: !462)
!468 = distinct !DISubprogram(name: "vatomic32_get_sub_rlx", scope: !301, file: !301, line: 2677, type: !390, scopeLine: 2678, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!469 = !DILocalVariable(name: "a", arg: 1, scope: !468, file: !301, line: 2677, type: !304)
!470 = !DILocation(line: 2677, column: 36, scope: !468)
!471 = !DILocalVariable(name: "v", arg: 2, scope: !468, file: !301, line: 2677, type: !11)
!472 = !DILocation(line: 2677, column: 49, scope: !468)
!473 = !DILocation(line: 2679, column: 5, scope: !468)
!474 = !{i64 2147958797}
!475 = !DILocalVariable(name: "tmp", scope: !468, file: !301, line: 2680, type: !11)
!476 = !DILocation(line: 2680, column: 15, scope: !468)
!477 = !DILocation(line: 2680, column: 41, scope: !468)
!478 = !DILocation(line: 2680, column: 44, scope: !468)
!479 = !DILocation(line: 2680, column: 48, scope: !468)
!480 = !DILocation(line: 2680, column: 21, scope: !468)
!481 = !DILocation(line: 2681, column: 5, scope: !468)
!482 = !{i64 2147958837}
!483 = !DILocation(line: 2682, column: 12, scope: !468)
!484 = !DILocation(line: 2682, column: 5, scope: !468)
!485 = distinct !DISubprogram(name: "vatomic32_xchg_rel", scope: !301, file: !301, line: 725, type: !390, scopeLine: 726, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!486 = !DILocalVariable(name: "a", arg: 1, scope: !485, file: !301, line: 725, type: !304)
!487 = !DILocation(line: 725, column: 33, scope: !485)
!488 = !DILocalVariable(name: "v", arg: 2, scope: !485, file: !301, line: 725, type: !11)
!489 = !DILocation(line: 725, column: 46, scope: !485)
!490 = !DILocation(line: 727, column: 5, scope: !485)
!491 = !{i64 2147948687}
!492 = !DILocalVariable(name: "tmp", scope: !485, file: !301, line: 728, type: !11)
!493 = !DILocation(line: 728, column: 15, scope: !485)
!494 = !DILocation(line: 729, column: 41, scope: !485)
!495 = !DILocation(line: 729, column: 44, scope: !485)
!496 = !DILocation(line: 729, column: 59, scope: !485)
!497 = !DILocation(line: 729, column: 20, scope: !485)
!498 = !DILocation(line: 730, column: 5, scope: !485)
!499 = !{i64 2147948727}
!500 = !DILocation(line: 731, column: 12, scope: !485)
!501 = !DILocation(line: 731, column: 5, scope: !485)
!502 = distinct !DISubprogram(name: "vfutex_wake", scope: !56, file: !56, line: 33, type: !356, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!503 = !DILocalVariable(name: "m", arg: 1, scope: !502, file: !56, line: 33, type: !304)
!504 = !DILocation(line: 33, column: 26, scope: !502)
!505 = !DILocalVariable(name: "v", arg: 2, scope: !502, file: !56, line: 33, type: !11)
!506 = !DILocation(line: 33, column: 39, scope: !502)
!507 = !DILocation(line: 35, column: 5, scope: !502)
!508 = !DILocation(line: 35, column: 5, scope: !509)
!509 = distinct !DILexicalBlock(scope: !502, file: !56, line: 35, column: 5)
!510 = !DILocation(line: 35, column: 5, scope: !511)
!511 = distinct !DILexicalBlock(scope: !509, file: !56, line: 35, column: 5)
!512 = !DILocation(line: 35, column: 5, scope: !513)
!513 = distinct !DILexicalBlock(scope: !511, file: !56, line: 35, column: 5)
!514 = !DILocation(line: 35, column: 5, scope: !515)
!515 = distinct !DILexicalBlock(scope: !513, file: !56, line: 35, column: 5)
!516 = !DILocation(line: 36, column: 5, scope: !502)
!517 = !DILocation(line: 37, column: 1, scope: !502)
!518 = distinct !DISubprogram(name: "vatomic32_inc_rel", scope: !327, file: !327, line: 2946, type: !328, scopeLine: 2947, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!519 = !DILocalVariable(name: "a", arg: 1, scope: !518, file: !327, line: 2946, type: !304)
!520 = !DILocation(line: 2946, column: 32, scope: !518)
!521 = !DILocation(line: 2948, column: 33, scope: !518)
!522 = !DILocation(line: 2948, column: 11, scope: !518)
!523 = !DILocation(line: 2949, column: 1, scope: !518)
!524 = distinct !DISubprogram(name: "vatomic32_get_inc_rel", scope: !327, file: !327, line: 2506, type: !382, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!525 = !DILocalVariable(name: "a", arg: 1, scope: !524, file: !327, line: 2506, type: !304)
!526 = !DILocation(line: 2506, column: 36, scope: !524)
!527 = !DILocation(line: 2508, column: 34, scope: !524)
!528 = !DILocation(line: 2508, column: 12, scope: !524)
!529 = !DILocation(line: 2508, column: 5, scope: !524)
!530 = distinct !DISubprogram(name: "vatomic32_get_add_rel", scope: !301, file: !301, line: 2379, type: !390, scopeLine: 2380, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !91)
!531 = !DILocalVariable(name: "a", arg: 1, scope: !530, file: !301, line: 2379, type: !304)
!532 = !DILocation(line: 2379, column: 36, scope: !530)
!533 = !DILocalVariable(name: "v", arg: 2, scope: !530, file: !301, line: 2379, type: !11)
!534 = !DILocation(line: 2379, column: 49, scope: !530)
!535 = !DILocation(line: 2381, column: 5, scope: !530)
!536 = !{i64 2147957159}
!537 = !DILocalVariable(name: "tmp", scope: !530, file: !301, line: 2382, type: !11)
!538 = !DILocation(line: 2382, column: 15, scope: !530)
!539 = !DILocation(line: 2382, column: 52, scope: !530)
!540 = !DILocation(line: 2382, column: 55, scope: !530)
!541 = !DILocation(line: 2382, column: 59, scope: !530)
!542 = !DILocation(line: 2382, column: 32, scope: !530)
!543 = !DILocation(line: 2383, column: 5, scope: !530)
!544 = !{i64 2147957199}
!545 = !DILocation(line: 2384, column: 12, scope: !530)
!546 = !DILocation(line: 2384, column: 5, scope: !530)
