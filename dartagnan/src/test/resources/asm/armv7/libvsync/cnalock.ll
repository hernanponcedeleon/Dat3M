; ModuleID = '/opt/libvsync/test/spinlock/cnalock.c'
source_filename = "/opt/libvsync/test/spinlock/cnalock.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.vatomic32_s = type { i32 }
%struct.cnalock_s = type { %struct.vatomicptr_s }
%struct.vatomicptr_s = type { ptr }
%struct.cna_node_s = type { %struct.vatomicptr_s, %struct.vatomicptr_s, %struct.vatomic32_s }

@rand = dso_local global %struct.vatomic32_s zeroinitializer, align 4, !dbg !0
@g_cs_x = internal global i32 0, align 4, !dbg !67
@g_cs_y = internal global i32 0, align 4, !dbg !69
@.str = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !34
@.str.1 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/test/include/test/boilerplate/lock.h\00", align 1, !dbg !41
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !46
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (4 + 0 + 0)\00", align 1, !dbg !50
@lock = dso_local global %struct.cnalock_s zeroinitializer, align 4, !dbg !55
@nodes = dso_local global [4 x %struct.cna_node_s] zeroinitializer, align 4, !dbg !62

; Function Attrs: noinline nounwind optnone
define dso_local void @init() #0 !dbg !79 {
  ret void, !dbg !82
}

; Function Attrs: noinline nounwind optnone
define dso_local void @fini() #0 !dbg !83 {
  ret void, !dbg !84
}

; Function Attrs: noinline nounwind optnone
define dso_local void @cs() #0 !dbg !85 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !86
  %2 = add i32 %1, 1, !dbg !86
  store i32 %2, ptr @g_cs_x, align 4, !dbg !86
  %3 = load i32, ptr @g_cs_y, align 4, !dbg !87
  %4 = add i32 %3, 1, !dbg !87
  store i32 %4, ptr @g_cs_y, align 4, !dbg !87
  ret void, !dbg !88
}

; Function Attrs: noinline nounwind optnone
define dso_local void @check() #0 !dbg !89 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !90
  %2 = load i32, ptr @g_cs_y, align 4, !dbg !90
  %3 = icmp eq i32 %1, %2, !dbg !90
  br i1 %3, label %4, label %5, !dbg !93

4:                                                ; preds = %0
  br label %6, !dbg !93

5:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 117, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !90
  unreachable, !dbg !90

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !94
  %8 = icmp eq i32 %7, 4, !dbg !94
  br i1 %8, label %9, label %10, !dbg !97

9:                                                ; preds = %6
  br label %11, !dbg !97

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 118, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !94
  unreachable, !dbg !94

11:                                               ; preds = %9
  ret void, !dbg !98
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !99 {
  %1 = alloca i32, align 4
  %2 = alloca [4 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !104, !DIExpression(), !109)
  call void @init(), !dbg !110
    #dbg_declare(ptr %3, !111, !DIExpression(), !113)
  store i32 0, ptr %3, align 4, !dbg !113
  br label %5, !dbg !114

5:                                                ; preds = %14, %0
  %6 = load i32, ptr %3, align 4, !dbg !115
  %7 = icmp ult i32 %6, 4, !dbg !117
  br i1 %7, label %8, label %17, !dbg !118

8:                                                ; preds = %5
  %9 = load i32, ptr %3, align 4, !dbg !119
  %10 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %9, !dbg !121
  %11 = load i32, ptr %3, align 4, !dbg !122
  %12 = inttoptr i32 %11 to ptr, !dbg !123
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #5, !dbg !124
  br label %14, !dbg !125

14:                                               ; preds = %8
  %15 = load i32, ptr %3, align 4, !dbg !126
  %16 = add i32 %15, 1, !dbg !126
  store i32 %16, ptr %3, align 4, !dbg !126
  br label %5, !dbg !127, !llvm.loop !128

17:                                               ; preds = %5
  call void @post(), !dbg !131
    #dbg_declare(ptr %4, !132, !DIExpression(), !134)
  store i32 0, ptr %4, align 4, !dbg !134
  br label %18, !dbg !135

18:                                               ; preds = %26, %17
  %19 = load i32, ptr %4, align 4, !dbg !136
  %20 = icmp ult i32 %19, 4, !dbg !138
  br i1 %20, label %21, label %29, !dbg !139

21:                                               ; preds = %18
  %22 = load i32, ptr %4, align 4, !dbg !140
  %23 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %22, !dbg !142
  %24 = load i32, ptr %23, align 4, !dbg !142
  %25 = call i32 @pthread_join(i32 noundef %24, ptr noundef null), !dbg !143
  br label %26, !dbg !144

26:                                               ; preds = %21
  %27 = load i32, ptr %4, align 4, !dbg !145
  %28 = add i32 %27, 1, !dbg !145
  store i32 %28, ptr %4, align 4, !dbg !145
  br label %18, !dbg !146, !llvm.loop !147

29:                                               ; preds = %18
  call void @check(), !dbg !149
  call void @fini(), !dbg !150
  ret i32 0, !dbg !151
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define internal ptr @run(ptr noundef %0) #0 !dbg !152 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !155, !DIExpression(), !156)
    #dbg_declare(ptr %3, !157, !DIExpression(), !158)
  %7 = load ptr, ptr %2, align 4, !dbg !159
  %8 = ptrtoint ptr %7 to i32, !dbg !160
  store i32 %8, ptr %3, align 4, !dbg !158
    #dbg_declare(ptr %4, !161, !DIExpression(), !163)
  store i32 0, ptr %4, align 4, !dbg !163
  br label %9, !dbg !164

9:                                                ; preds = %64, %1
  %10 = load i32, ptr %4, align 4, !dbg !165
  %11 = icmp eq i32 %10, 0, !dbg !167
  br i1 %11, label %21, label %12, !dbg !168

12:                                               ; preds = %9
  %13 = load i32, ptr %4, align 4, !dbg !169
  %14 = icmp eq i32 %13, 1, !dbg !169
  br i1 %14, label %15, label %19, !dbg !169

15:                                               ; preds = %12
  %16 = load i32, ptr %3, align 4, !dbg !169
  %17 = add i32 %16, 1, !dbg !169
  %18 = icmp ult i32 %17, 1, !dbg !169
  br label %19

19:                                               ; preds = %15, %12
  %20 = phi i1 [ false, %12 ], [ %18, %15 ], !dbg !170
  br label %21, !dbg !168

21:                                               ; preds = %19, %9
  %22 = phi i1 [ true, %9 ], [ %20, %19 ]
  br i1 %22, label %23, label %67, !dbg !171

23:                                               ; preds = %21
    #dbg_declare(ptr %5, !172, !DIExpression(), !175)
  store i32 0, ptr %5, align 4, !dbg !175
  br label %24, !dbg !176

24:                                               ; preds = %40, %23
  %25 = load i32, ptr %5, align 4, !dbg !177
  %26 = icmp eq i32 %25, 0, !dbg !179
  br i1 %26, label %36, label %27, !dbg !180

27:                                               ; preds = %24
  %28 = load i32, ptr %5, align 4, !dbg !181
  %29 = icmp eq i32 %28, 1, !dbg !181
  br i1 %29, label %30, label %34, !dbg !181

30:                                               ; preds = %27
  %31 = load i32, ptr %3, align 4, !dbg !181
  %32 = add i32 %31, 1, !dbg !181
  %33 = icmp ult i32 %32, 1, !dbg !181
  br label %34

34:                                               ; preds = %30, %27
  %35 = phi i1 [ false, %27 ], [ %33, %30 ], !dbg !182
  br label %36, !dbg !180

36:                                               ; preds = %34, %24
  %37 = phi i1 [ true, %24 ], [ %35, %34 ]
  br i1 %37, label %38, label %43, !dbg !183

38:                                               ; preds = %36
  %39 = load i32, ptr %3, align 4, !dbg !184
  call void @acquire(i32 noundef %39), !dbg !186
  call void @cs(), !dbg !187
  br label %40, !dbg !188

40:                                               ; preds = %38
  %41 = load i32, ptr %5, align 4, !dbg !189
  %42 = add nsw i32 %41, 1, !dbg !189
  store i32 %42, ptr %5, align 4, !dbg !189
  br label %24, !dbg !190, !llvm.loop !191

43:                                               ; preds = %36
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

; Function Attrs: noinline nounwind optnone
define dso_local void @post() #0 !dbg !218 {
  call void @vatomic32_write_rlx(ptr noundef @rand, i32 noundef 1), !dbg !219
  ret void, !dbg !220
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !221 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !226, !DIExpression(), !227)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !228, !DIExpression(), !229)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !230, !srcloc !231
  %6 = load ptr, ptr %3, align 4, !dbg !232
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !233
  %8 = load i32, ptr %4, align 4, !dbg !234
  store i32 %8, ptr %5, align 4, !dbg !235
  %9 = load i32, ptr %5, align 4, !dbg !235
  store atomic i32 %9, ptr %7 monotonic, align 4, !dbg !235
  call void asm sideeffect "", "~{memory}"() #5, !dbg !236, !srcloc !237
  ret void, !dbg !238
}

; Function Attrs: noinline nounwind optnone
define dso_local void @acquire(i32 noundef %0) #0 !dbg !239 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !242, !DIExpression(), !243)
  %3 = load i32, ptr %2, align 4, !dbg !244
  %4 = getelementptr inbounds [4 x %struct.cna_node_s], ptr @nodes, i32 0, i32 %3, !dbg !245
  %5 = load i32, ptr %2, align 4, !dbg !246
  %6 = icmp ult i32 %5, 2, !dbg !246
  %7 = zext i1 %6 to i32, !dbg !246
  call void @cnalock_acquire(ptr noundef @lock, ptr noundef %4, i32 noundef %7), !dbg !247
  ret void, !dbg !248
}

; Function Attrs: noinline nounwind optnone
define internal void @cnalock_acquire(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 !dbg !249 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !253, !DIExpression(), !254)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !255, !DIExpression(), !256)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !257, !DIExpression(), !258)
  %8 = load ptr, ptr %5, align 4, !dbg !259
  %9 = getelementptr inbounds %struct.cna_node_s, ptr %8, i32 0, i32 0, !dbg !260
  call void @vatomicptr_write_rlx(ptr noundef %9, ptr noundef null), !dbg !261
  %10 = load ptr, ptr %5, align 4, !dbg !262
  %11 = getelementptr inbounds %struct.cna_node_s, ptr %10, i32 0, i32 1, !dbg !263
  call void @vatomicptr_write_rlx(ptr noundef %11, ptr noundef null), !dbg !264
  %12 = load ptr, ptr %5, align 4, !dbg !265
  %13 = getelementptr inbounds %struct.cna_node_s, ptr %12, i32 0, i32 2, !dbg !266
  call void @vatomic32_write_rlx(ptr noundef %13, i32 noundef -1), !dbg !267
    #dbg_declare(ptr %7, !268, !DIExpression(), !269)
  %14 = load ptr, ptr %4, align 4, !dbg !270
  %15 = getelementptr inbounds %struct.cnalock_s, ptr %14, i32 0, i32 0, !dbg !271
  %16 = load ptr, ptr %5, align 4, !dbg !272
  %17 = call ptr @vatomicptr_xchg(ptr noundef %15, ptr noundef %16), !dbg !273
  store ptr %17, ptr %7, align 4, !dbg !269
  %18 = load ptr, ptr %7, align 4, !dbg !274
  %19 = icmp ne ptr %18, null, !dbg !274
  br i1 %19, label %23, label %20, !dbg !276

20:                                               ; preds = %3
  %21 = load ptr, ptr %5, align 4, !dbg !277
  %22 = getelementptr inbounds %struct.cna_node_s, ptr %21, i32 0, i32 0, !dbg !279
  call void @vatomicptr_write_rlx(ptr noundef %22, ptr noundef inttoptr (i32 1 to ptr)), !dbg !280
  br label %33, !dbg !281

23:                                               ; preds = %3
  %24 = load ptr, ptr %5, align 4, !dbg !282
  %25 = getelementptr inbounds %struct.cna_node_s, ptr %24, i32 0, i32 2, !dbg !283
  %26 = load i32, ptr %6, align 4, !dbg !284
  call void @vatomic32_write_rlx(ptr noundef %25, i32 noundef %26), !dbg !285
  %27 = load ptr, ptr %7, align 4, !dbg !286
  %28 = getelementptr inbounds %struct.cna_node_s, ptr %27, i32 0, i32 1, !dbg !287
  %29 = load ptr, ptr %5, align 4, !dbg !288
  call void @vatomicptr_write_rel(ptr noundef %28, ptr noundef %29), !dbg !289
  %30 = load ptr, ptr %5, align 4, !dbg !290
  %31 = getelementptr inbounds %struct.cna_node_s, ptr %30, i32 0, i32 0, !dbg !291
  %32 = call ptr @vatomicptr_await_neq_acq(ptr noundef %31, ptr noundef null), !dbg !292
  br label %33, !dbg !293

33:                                               ; preds = %23, %20
  ret void, !dbg !293
}

; Function Attrs: noinline nounwind optnone
define dso_local void @release(i32 noundef %0) #0 !dbg !294 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !295, !DIExpression(), !296)
  %3 = load i32, ptr %2, align 4, !dbg !297
  %4 = getelementptr inbounds [4 x %struct.cna_node_s], ptr @nodes, i32 0, i32 %3, !dbg !298
  %5 = load i32, ptr %2, align 4, !dbg !299
  %6 = icmp ult i32 %5, 2, !dbg !299
  %7 = zext i1 %6 to i32, !dbg !299
  call void @cnalock_release(ptr noundef @lock, ptr noundef %4, i32 noundef %7), !dbg !300
  ret void, !dbg !301
}

; Function Attrs: noinline nounwind optnone
define internal void @cnalock_release(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 !dbg !302 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 4
  %8 = alloca ptr, align 4
  %9 = alloca ptr, align 4
  %10 = alloca ptr, align 4
  %11 = alloca ptr, align 4
  %12 = alloca ptr, align 4
  %13 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !303, !DIExpression(), !304)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !305, !DIExpression(), !306)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !307, !DIExpression(), !308)
    #dbg_declare(ptr %7, !309, !DIExpression(), !310)
  %14 = load ptr, ptr %5, align 4, !dbg !311
  %15 = getelementptr inbounds %struct.cna_node_s, ptr %14, i32 0, i32 1, !dbg !312
  %16 = call ptr @vatomicptr_read_acq(ptr noundef %15), !dbg !313
  store ptr %16, ptr %7, align 4, !dbg !310
    #dbg_declare(ptr %8, !314, !DIExpression(), !315)
  %17 = load ptr, ptr %5, align 4, !dbg !316
  %18 = getelementptr inbounds %struct.cna_node_s, ptr %17, i32 0, i32 0, !dbg !317
  %19 = call ptr @vatomicptr_read_rlx(ptr noundef %18), !dbg !318
  store ptr %19, ptr %8, align 4, !dbg !315
  %20 = load ptr, ptr %7, align 4, !dbg !319
  %21 = icmp ne ptr %20, null, !dbg !319
  br i1 %21, label %57, label %22, !dbg !321

22:                                               ; preds = %3
  %23 = load ptr, ptr %8, align 4, !dbg !322
  %24 = icmp eq ptr %23, inttoptr (i32 1 to ptr), !dbg !325
  br i1 %24, label %25, label %34, !dbg !326

25:                                               ; preds = %22
  %26 = load ptr, ptr %4, align 4, !dbg !327
  %27 = getelementptr inbounds %struct.cnalock_s, ptr %26, i32 0, i32 0, !dbg !330
  %28 = load ptr, ptr %5, align 4, !dbg !331
  %29 = call ptr @vatomicptr_cmpxchg_rel(ptr noundef %27, ptr noundef %28, ptr noundef null), !dbg !332
  %30 = load ptr, ptr %5, align 4, !dbg !333
  %31 = icmp eq ptr %29, %30, !dbg !334
  br i1 %31, label %32, label %33, !dbg !335

32:                                               ; preds = %25
  br label %91, !dbg !336

33:                                               ; preds = %25
  br label %53, !dbg !338

34:                                               ; preds = %22
    #dbg_declare(ptr %9, !339, !DIExpression(), !341)
  %35 = load ptr, ptr %8, align 4, !dbg !342
  store ptr %35, ptr %9, align 4, !dbg !341
    #dbg_declare(ptr %10, !343, !DIExpression(), !344)
  %36 = load ptr, ptr %9, align 4, !dbg !345
  %37 = getelementptr inbounds %struct.cna_node_s, ptr %36, i32 0, i32 1, !dbg !346
  %38 = call ptr @vatomicptr_xchg_rlx(ptr noundef %37, ptr noundef null), !dbg !347
  store ptr %38, ptr %10, align 4, !dbg !344
  %39 = load ptr, ptr %4, align 4, !dbg !348
  %40 = getelementptr inbounds %struct.cnalock_s, ptr %39, i32 0, i32 0, !dbg !350
  %41 = load ptr, ptr %5, align 4, !dbg !351
  %42 = load ptr, ptr %9, align 4, !dbg !352
  %43 = call ptr @vatomicptr_cmpxchg_rel(ptr noundef %40, ptr noundef %41, ptr noundef %42), !dbg !353
  %44 = load ptr, ptr %5, align 4, !dbg !354
  %45 = icmp eq ptr %43, %44, !dbg !355
  br i1 %45, label %46, label %49, !dbg !356

46:                                               ; preds = %34
  %47 = load ptr, ptr %10, align 4, !dbg !357
  %48 = getelementptr inbounds %struct.cna_node_s, ptr %47, i32 0, i32 0, !dbg !359
  call void @vatomicptr_write_rel(ptr noundef %48, ptr noundef inttoptr (i32 1 to ptr)), !dbg !360
  br label %91, !dbg !361

49:                                               ; preds = %34
  %50 = load ptr, ptr %9, align 4, !dbg !362
  %51 = getelementptr inbounds %struct.cna_node_s, ptr %50, i32 0, i32 1, !dbg !363
  %52 = load ptr, ptr %10, align 4, !dbg !364
  call void @vatomicptr_write_rlx(ptr noundef %51, ptr noundef %52), !dbg !365
  br label %53

53:                                               ; preds = %49, %33
  %54 = load ptr, ptr %5, align 4, !dbg !366
  %55 = getelementptr inbounds %struct.cna_node_s, ptr %54, i32 0, i32 1, !dbg !367
  %56 = call ptr @vatomicptr_await_neq_acq(ptr noundef %55, ptr noundef null), !dbg !368
  store ptr %56, ptr %7, align 4, !dbg !369
  br label %57, !dbg !370

57:                                               ; preds = %53, %3
    #dbg_declare(ptr %11, !371, !DIExpression(), !372)
  store ptr null, ptr %11, align 4, !dbg !372
    #dbg_declare(ptr %12, !373, !DIExpression(), !374)
  store ptr inttoptr (i32 1 to ptr), ptr %12, align 4, !dbg !374
    #dbg_declare(ptr %13, !375, !DIExpression(), !376)
  %58 = call i32 @_cnalock_keep_lock_local(), !dbg !377
  store i32 %58, ptr %13, align 4, !dbg !376
  %59 = load i32, ptr %13, align 4, !dbg !378
  %60 = icmp ne i32 %59, 0, !dbg !378
  br i1 %60, label %61, label %68, !dbg !380

61:                                               ; preds = %57
  %62 = load ptr, ptr %5, align 4, !dbg !381
  %63 = load i32, ptr %6, align 4, !dbg !383
  %64 = call ptr @_cnalock_find_successor(ptr noundef %62, i32 noundef %63), !dbg !384
  store ptr %64, ptr %11, align 4, !dbg !385
  %65 = load ptr, ptr %5, align 4, !dbg !386
  %66 = getelementptr inbounds %struct.cna_node_s, ptr %65, i32 0, i32 0, !dbg !387
  %67 = call ptr @vatomicptr_read_rlx(ptr noundef %66), !dbg !388
  store ptr %67, ptr %8, align 4, !dbg !389
  br label %68, !dbg !390

68:                                               ; preds = %61, %57
  %69 = load i32, ptr %13, align 4, !dbg !391
  %70 = icmp ne i32 %69, 0, !dbg !391
  br i1 %70, label %71, label %76, !dbg !393

71:                                               ; preds = %68
  %72 = load ptr, ptr %11, align 4, !dbg !394
  %73 = icmp ne ptr %72, null, !dbg !394
  br i1 %73, label %74, label %76, !dbg !395

74:                                               ; preds = %71
  %75 = load ptr, ptr %8, align 4, !dbg !396
  store ptr %75, ptr %12, align 4, !dbg !398
  br label %87, !dbg !399

76:                                               ; preds = %71, %68
  %77 = load ptr, ptr %8, align 4, !dbg !400
  %78 = icmp ugt ptr %77, inttoptr (i32 1 to ptr), !dbg !402
  br i1 %78, label %79, label %84, !dbg !403

79:                                               ; preds = %76
  %80 = load ptr, ptr %8, align 4, !dbg !404
  %81 = getelementptr inbounds %struct.cna_node_s, ptr %80, i32 0, i32 1, !dbg !406
  %82 = load ptr, ptr %7, align 4, !dbg !407
  %83 = call ptr @vatomicptr_xchg_rlx(ptr noundef %81, ptr noundef %82), !dbg !408
  store ptr %83, ptr %11, align 4, !dbg !409
  br label %86, !dbg !410

84:                                               ; preds = %76
  %85 = load ptr, ptr %7, align 4, !dbg !411
  store ptr %85, ptr %11, align 4, !dbg !413
  br label %86

86:                                               ; preds = %84, %79
  br label %87

87:                                               ; preds = %86, %74
  %88 = load ptr, ptr %11, align 4, !dbg !414
  %89 = getelementptr inbounds %struct.cna_node_s, ptr %88, i32 0, i32 0, !dbg !415
  %90 = load ptr, ptr %12, align 4, !dbg !416
  call void @vatomicptr_write_rel(ptr noundef %89, ptr noundef %90), !dbg !417
  br label %91, !dbg !418

91:                                               ; preds = %87, %46, %32
  ret void, !dbg !418
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomicptr_write_rlx(ptr noundef %0, ptr noundef %1) #0 !dbg !419 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !423, !DIExpression(), !424)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !425, !DIExpression(), !426)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !427, !srcloc !428
  %6 = load ptr, ptr %3, align 4, !dbg !429
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !430
  %8 = load ptr, ptr %4, align 4, !dbg !431
  store ptr %8, ptr %5, align 4, !dbg !432
  %9 = load i32, ptr %5, align 4, !dbg !432
  store atomic i32 %9, ptr %7 monotonic, align 4, !dbg !432
  call void asm sideeffect "", "~{memory}"() #5, !dbg !433, !srcloc !434
  ret void, !dbg !435
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_xchg(ptr noundef %0, ptr noundef %1) #0 !dbg !436 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !439, !DIExpression(), !440)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !441, !DIExpression(), !442)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !443, !srcloc !444
    #dbg_declare(ptr %5, !445, !DIExpression(), !446)
  %8 = load ptr, ptr %3, align 4, !dbg !447
  %9 = getelementptr inbounds %struct.vatomicptr_s, ptr %8, i32 0, i32 0, !dbg !448
  %10 = load ptr, ptr %4, align 4, !dbg !449
  store ptr %10, ptr %6, align 4, !dbg !450
  %11 = load i32, ptr %6, align 4, !dbg !450
  %12 = atomicrmw xchg ptr %9, i32 %11 seq_cst, align 4, !dbg !450
  store i32 %12, ptr %7, align 4, !dbg !450
  %13 = load ptr, ptr %7, align 4, !dbg !450
  store ptr %13, ptr %5, align 4, !dbg !446
  call void asm sideeffect "", "~{memory}"() #5, !dbg !451, !srcloc !452
  %14 = load ptr, ptr %5, align 4, !dbg !453
  ret ptr %14, !dbg !454
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomicptr_write_rel(ptr noundef %0, ptr noundef %1) #0 !dbg !455 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !456, !DIExpression(), !457)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !458, !DIExpression(), !459)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !460, !srcloc !461
  %6 = load ptr, ptr %3, align 4, !dbg !462
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !463
  %8 = load ptr, ptr %4, align 4, !dbg !464
  store ptr %8, ptr %5, align 4, !dbg !465
  %9 = load i32, ptr %5, align 4, !dbg !465
  store atomic i32 %9, ptr %7 release, align 4, !dbg !465
  call void asm sideeffect "", "~{memory}"() #5, !dbg !466, !srcloc !467
  ret void, !dbg !468
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_await_neq_acq(ptr noundef %0, ptr noundef %1) #0 !dbg !469 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !475, !DIExpression(), !476)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !477, !DIExpression(), !478)
    #dbg_declare(ptr %5, !479, !DIExpression(), !480)
  store ptr null, ptr %5, align 4, !dbg !480
    #dbg_declare(ptr %6, !481, !DIExpression(), !483)
  store i32 0, ptr %6, align 4, !dbg !483
  br label %7, !dbg !483

7:                                                ; preds = %18, %2
  %8 = load ptr, ptr %3, align 4, !dbg !484
  %9 = call ptr @vatomicptr_read_acq(ptr noundef %8), !dbg !484
  store ptr %9, ptr %5, align 4, !dbg !484
  %10 = load ptr, ptr %5, align 4, !dbg !484
  %11 = load ptr, ptr %4, align 4, !dbg !484
  %12 = icmp eq ptr %10, %11, !dbg !484
  %13 = zext i1 %12 to i32, !dbg !484
  store i32 %13, ptr %6, align 4, !dbg !484
  %14 = load i32, ptr %6, align 4, !dbg !484
  %15 = icmp ne i32 %14, 0, !dbg !483
  br i1 %15, label %16, label %19, !dbg !483

16:                                               ; preds = %7
  br label %17, !dbg !486

17:                                               ; preds = %16
  br label %18, !dbg !488

18:                                               ; preds = %17
  br label %7, !dbg !484, !llvm.loop !490

19:                                               ; preds = %7
  %20 = load ptr, ptr %5, align 4, !dbg !492
  ret ptr %20, !dbg !493
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_read_acq(ptr noundef %0) #0 !dbg !494 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !497, !DIExpression(), !498)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !499, !srcloc !500
    #dbg_declare(ptr %3, !501, !DIExpression(), !502)
  %5 = load ptr, ptr %2, align 4, !dbg !503
  %6 = getelementptr inbounds %struct.vatomicptr_s, ptr %5, i32 0, i32 0, !dbg !504
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !505
  store i32 %7, ptr %4, align 4, !dbg !505
  %8 = load ptr, ptr %4, align 4, !dbg !505
  store ptr %8, ptr %3, align 4, !dbg !502
  call void asm sideeffect "", "~{memory}"() #5, !dbg !506, !srcloc !507
  %9 = load ptr, ptr %3, align 4, !dbg !508
  ret ptr %9, !dbg !509
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_read_rlx(ptr noundef %0) #0 !dbg !510 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !511, !DIExpression(), !512)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !513, !srcloc !514
    #dbg_declare(ptr %3, !515, !DIExpression(), !516)
  %5 = load ptr, ptr %2, align 4, !dbg !517
  %6 = getelementptr inbounds %struct.vatomicptr_s, ptr %5, i32 0, i32 0, !dbg !518
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !519
  store i32 %7, ptr %4, align 4, !dbg !519
  %8 = load ptr, ptr %4, align 4, !dbg !519
  store ptr %8, ptr %3, align 4, !dbg !516
  call void asm sideeffect "", "~{memory}"() #5, !dbg !520, !srcloc !521
  %9 = load ptr, ptr %3, align 4, !dbg !522
  ret ptr %9, !dbg !523
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_cmpxchg_rel(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !524 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca ptr, align 4
  %8 = alloca ptr, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !527, !DIExpression(), !528)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !529, !DIExpression(), !530)
  store ptr %2, ptr %6, align 4
    #dbg_declare(ptr %6, !531, !DIExpression(), !532)
    #dbg_declare(ptr %7, !533, !DIExpression(), !534)
  %10 = load ptr, ptr %5, align 4, !dbg !535
  store ptr %10, ptr %7, align 4, !dbg !534
  call void asm sideeffect "", "~{memory}"() #5, !dbg !536, !srcloc !537
  %11 = load ptr, ptr %4, align 4, !dbg !538
  %12 = getelementptr inbounds %struct.vatomicptr_s, ptr %11, i32 0, i32 0, !dbg !539
  %13 = load ptr, ptr %6, align 4, !dbg !540
  store ptr %13, ptr %8, align 4, !dbg !541
  %14 = load i32, ptr %7, align 4, !dbg !541
  %15 = load i32, ptr %8, align 4, !dbg !541
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 release monotonic, align 4, !dbg !541
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !541
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !541
  br i1 %18, label %20, label %19, !dbg !541

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !541
  br label %20, !dbg !541

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !541
  store i8 %21, ptr %9, align 1, !dbg !541
  %22 = load i8, ptr %9, align 1, !dbg !541
  %23 = trunc i8 %22 to i1, !dbg !541
  call void asm sideeffect "", "~{memory}"() #5, !dbg !542, !srcloc !543
  %24 = load ptr, ptr %7, align 4, !dbg !544
  ret ptr %24, !dbg !545
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_xchg_rlx(ptr noundef %0, ptr noundef %1) #0 !dbg !546 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !547, !DIExpression(), !548)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !549, !DIExpression(), !550)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !551, !srcloc !552
    #dbg_declare(ptr %5, !553, !DIExpression(), !554)
  %8 = load ptr, ptr %3, align 4, !dbg !555
  %9 = getelementptr inbounds %struct.vatomicptr_s, ptr %8, i32 0, i32 0, !dbg !556
  %10 = load ptr, ptr %4, align 4, !dbg !557
  store ptr %10, ptr %6, align 4, !dbg !558
  %11 = load i32, ptr %6, align 4, !dbg !558
  %12 = atomicrmw xchg ptr %9, i32 %11 monotonic, align 4, !dbg !558
  store i32 %12, ptr %7, align 4, !dbg !558
  %13 = load ptr, ptr %7, align 4, !dbg !558
  store ptr %13, ptr %5, align 4, !dbg !554
  call void asm sideeffect "", "~{memory}"() #5, !dbg !559, !srcloc !560
  %14 = load ptr, ptr %5, align 4, !dbg !561
  ret ptr %14, !dbg !562
}

; Function Attrs: noinline nounwind optnone
define internal i32 @_cnalock_keep_lock_local() #0 !dbg !563 {
  %1 = call i32 @vatomic32_read_rlx(ptr noundef @rand), !dbg !566
  ret i32 %1, !dbg !567
}

; Function Attrs: noinline nounwind optnone
define internal ptr @_cnalock_find_successor(ptr noundef %0, i32 noundef %1) #0 !dbg !568 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 4
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 4
  %9 = alloca ptr, align 4
  %10 = alloca ptr, align 4
  %11 = alloca ptr, align 4
  %12 = alloca ptr, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !571, !DIExpression(), !572)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !573, !DIExpression(), !574)
    #dbg_declare(ptr %6, !575, !DIExpression(), !576)
  %13 = load ptr, ptr %4, align 4, !dbg !577
  %14 = getelementptr inbounds %struct.cna_node_s, ptr %13, i32 0, i32 1, !dbg !578
  %15 = call ptr @vatomicptr_read_rlx(ptr noundef %14), !dbg !579
  store ptr %15, ptr %6, align 4, !dbg !576
    #dbg_declare(ptr %7, !580, !DIExpression(), !581)
  %16 = load ptr, ptr %4, align 4, !dbg !582
  %17 = getelementptr inbounds %struct.cna_node_s, ptr %16, i32 0, i32 2, !dbg !583
  %18 = call i32 @vatomic32_read_rlx(ptr noundef %17), !dbg !584
  store i32 %18, ptr %7, align 4, !dbg !581
  %19 = load i32, ptr %7, align 4, !dbg !585
  %20 = icmp eq i32 %19, -1, !dbg !587
  br i1 %20, label %21, label %23, !dbg !588

21:                                               ; preds = %2
  %22 = load i32, ptr %5, align 4, !dbg !589
  store i32 %22, ptr %7, align 4, !dbg !591
  br label %23, !dbg !592

23:                                               ; preds = %21, %2
    #dbg_declare(ptr %8, !593, !DIExpression(), !594)
  %24 = load ptr, ptr %6, align 4, !dbg !595
  store ptr %24, ptr %8, align 4, !dbg !594
    #dbg_declare(ptr %9, !596, !DIExpression(), !597)
  %25 = load ptr, ptr %6, align 4, !dbg !598
  store ptr %25, ptr %9, align 4, !dbg !597
    #dbg_declare(ptr %10, !599, !DIExpression(), !600)
  %26 = load ptr, ptr %6, align 4, !dbg !601
  store ptr %26, ptr %10, align 4, !dbg !603
  br label %27, !dbg !604

27:                                               ; preds = %39, %23
  %28 = load ptr, ptr %10, align 4, !dbg !605
  %29 = icmp ne ptr %28, null, !dbg !605
  br i1 %29, label %30, label %36, !dbg !607

30:                                               ; preds = %27
  %31 = load ptr, ptr %10, align 4, !dbg !608
  %32 = getelementptr inbounds %struct.cna_node_s, ptr %31, i32 0, i32 2, !dbg !609
  %33 = call i32 @vatomic32_read_rlx(ptr noundef %32), !dbg !610
  %34 = load i32, ptr %7, align 4, !dbg !611
  %35 = icmp ne i32 %33, %34, !dbg !612
  br label %36

36:                                               ; preds = %30, %27
  %37 = phi i1 [ false, %27 ], [ %35, %30 ], !dbg !613
  br i1 %37, label %38, label %44, !dbg !614

38:                                               ; preds = %36
  br label %39, !dbg !615

39:                                               ; preds = %38
  %40 = load ptr, ptr %10, align 4, !dbg !617
  store ptr %40, ptr %9, align 4, !dbg !618
  %41 = load ptr, ptr %10, align 4, !dbg !619
  %42 = getelementptr inbounds %struct.cna_node_s, ptr %41, i32 0, i32 1, !dbg !620
  %43 = call ptr @vatomicptr_read_acq(ptr noundef %42), !dbg !621
  store ptr %43, ptr %10, align 4, !dbg !622
  br label %27, !dbg !623, !llvm.loop !624

44:                                               ; preds = %36
  %45 = load ptr, ptr %10, align 4, !dbg !626
  %46 = icmp ne ptr %45, null, !dbg !626
  br i1 %46, label %48, label %47, !dbg !628

47:                                               ; preds = %44
  store ptr null, ptr %3, align 4, !dbg !629
  br label %74, !dbg !629

48:                                               ; preds = %44
  %49 = load ptr, ptr %10, align 4, !dbg !631
  %50 = load ptr, ptr %6, align 4, !dbg !633
  %51 = icmp eq ptr %49, %50, !dbg !634
  br i1 %51, label %52, label %54, !dbg !635

52:                                               ; preds = %48
  %53 = load ptr, ptr %6, align 4, !dbg !636
  store ptr %53, ptr %3, align 4, !dbg !638
  br label %74, !dbg !638

54:                                               ; preds = %48
    #dbg_declare(ptr %11, !639, !DIExpression(), !640)
  %55 = load ptr, ptr %4, align 4, !dbg !641
  %56 = getelementptr inbounds %struct.cna_node_s, ptr %55, i32 0, i32 0, !dbg !642
  %57 = call ptr @vatomicptr_read_rlx(ptr noundef %56), !dbg !643
  store ptr %57, ptr %11, align 4, !dbg !640
  %58 = load ptr, ptr %11, align 4, !dbg !644
  %59 = icmp ugt ptr %58, inttoptr (i32 1 to ptr), !dbg !646
  br i1 %59, label %60, label %66, !dbg !647

60:                                               ; preds = %54
    #dbg_declare(ptr %12, !648, !DIExpression(), !650)
  %61 = load ptr, ptr %11, align 4, !dbg !651
  %62 = getelementptr inbounds %struct.cna_node_s, ptr %61, i32 0, i32 1, !dbg !652
  %63 = load ptr, ptr %8, align 4, !dbg !653
  %64 = call ptr @vatomicptr_xchg_rlx(ptr noundef %62, ptr noundef %63), !dbg !654
  store ptr %64, ptr %12, align 4, !dbg !650
  %65 = load ptr, ptr %12, align 4, !dbg !655
  store ptr %65, ptr %8, align 4, !dbg !656
  br label %66, !dbg !657

66:                                               ; preds = %60, %54
  %67 = load ptr, ptr %9, align 4, !dbg !658
  %68 = getelementptr inbounds %struct.cna_node_s, ptr %67, i32 0, i32 1, !dbg !659
  %69 = load ptr, ptr %8, align 4, !dbg !660
  call void @vatomicptr_write_rlx(ptr noundef %68, ptr noundef %69), !dbg !661
  %70 = load ptr, ptr %4, align 4, !dbg !662
  %71 = getelementptr inbounds %struct.cna_node_s, ptr %70, i32 0, i32 0, !dbg !663
  %72 = load ptr, ptr %9, align 4, !dbg !664
  call void @vatomicptr_write_rlx(ptr noundef %71, ptr noundef %72), !dbg !665
  %73 = load ptr, ptr %10, align 4, !dbg !666
  store ptr %73, ptr %3, align 4, !dbg !667
  br label %74, !dbg !667

74:                                               ; preds = %66, %52, %47
  %75 = load ptr, ptr %3, align 4, !dbg !668
  ret ptr %75, !dbg !668
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !669 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !674, !DIExpression(), !675)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !676, !srcloc !677
    #dbg_declare(ptr %3, !678, !DIExpression(), !679)
  %5 = load ptr, ptr %2, align 4, !dbg !680
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !681
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !682
  store i32 %7, ptr %4, align 4, !dbg !682
  %8 = load i32, ptr %4, align 4, !dbg !682
  store i32 %8, ptr %3, align 4, !dbg !679
  call void asm sideeffect "", "~{memory}"() #5, !dbg !683, !srcloc !684
  %9 = load i32, ptr %3, align 4, !dbg !685
  ret i32 %9, !dbg !686
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!71, !72, !73, !74, !75, !76, !77}
!llvm.ident = !{!78}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "rand", scope: !2, file: !13, line: 47, type: !24, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !33, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/cnalock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "e1d1f815fdae065e7d56f044531c15cc")
!4 = !{!5, !6, !11, !28}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 45, baseType: !8)
!7 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !9, line: 85, baseType: !10)
!9 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!10 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 32)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "cna_node_t", file: !13, line: 34, baseType: !14)
!13 = !DIFile(filename: "libvsync/include/vsync/spinlock/cnalock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "dff71c1bc7d0265468f341c2ad207a8d")
!14 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "cna_node_s", file: !13, line: 30, size: 96, elements: !15)
!15 = !{!16, !22, !23}
!16 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !14, file: !13, line: 31, baseType: !17, size: 32, align: 32)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomicptr_t", file: !18, line: 45, baseType: !19)
!18 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!19 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomicptr_s", file: !18, line: 43, size: 32, align: 32, elements: !20)
!20 = !{!21}
!21 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !19, file: !18, line: 44, baseType: !5, size: 32)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !14, file: !13, line: 32, baseType: !17, size: 32, align: 32, offset: 32)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !14, file: !13, line: 33, baseType: !24, size: 32, align: 32, offset: 64)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !18, line: 35, baseType: !25)
!25 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !18, line: 33, size: 32, align: 32, elements: !26)
!26 = !{!27}
!27 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !25, file: !18, line: 34, baseType: !28, size: 32)
!28 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 43, baseType: !29)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !30, line: 26, baseType: !31)
!30 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!31 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !32, line: 42, baseType: !10)
!32 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!33 = !{!0, !34, !41, !46, !50, !55, !62, !67, !69}
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(scope: null, file: !36, line: 117, type: !37, isLocal: true, isDefinition: true)
!36 = !DIFile(filename: "libvsync/test/include/test/boilerplate/lock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "626073edf362a45241492ee04d206b12")
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 136, elements: !39)
!38 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!39 = !{!40}
!40 = !DISubrange(count: 17)
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(scope: null, file: !36, line: 117, type: !43, isLocal: true, isDefinition: true)
!43 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 408, elements: !44)
!44 = !{!45}
!45 = !DISubrange(count: 51)
!46 = !DIGlobalVariableExpression(var: !47, expr: !DIExpression())
!47 = distinct !DIGlobalVariable(scope: null, file: !36, line: 117, type: !48, isLocal: true, isDefinition: true)
!48 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 136, elements: !39)
!49 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !38)
!50 = !DIGlobalVariableExpression(var: !51, expr: !DIExpression())
!51 = distinct !DIGlobalVariable(scope: null, file: !36, line: 118, type: !52, isLocal: true, isDefinition: true)
!52 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 176, elements: !53)
!53 = !{!54}
!54 = !DISubrange(count: 22)
!55 = !DIGlobalVariableExpression(var: !56, expr: !DIExpression())
!56 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !57, line: 17, type: !58, isLocal: false, isDefinition: true)
!57 = !DIFile(filename: "libvsync/test/spinlock/cnalock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "e1d1f815fdae065e7d56f044531c15cc")
!58 = !DIDerivedType(tag: DW_TAG_typedef, name: "cnalock_t", file: !13, line: 38, baseType: !59)
!59 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "cnalock_s", file: !13, line: 36, size: 32, elements: !60)
!60 = !{!61}
!61 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !59, file: !13, line: 37, baseType: !17, size: 32, align: 32)
!62 = !DIGlobalVariableExpression(var: !63, expr: !DIExpression())
!63 = distinct !DIGlobalVariable(name: "nodes", scope: !2, file: !57, line: 18, type: !64, isLocal: false, isDefinition: true)
!64 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 384, elements: !65)
!65 = !{!66}
!66 = !DISubrange(count: 4)
!67 = !DIGlobalVariableExpression(var: !68, expr: !DIExpression())
!68 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !36, line: 105, type: !28, isLocal: true, isDefinition: true)
!69 = !DIGlobalVariableExpression(var: !70, expr: !DIExpression())
!70 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !36, line: 106, type: !28, isLocal: true, isDefinition: true)
!71 = !{i32 7, !"Dwarf Version", i32 5}
!72 = !{i32 2, !"Debug Info Version", i32 3}
!73 = !{i32 1, !"wchar_size", i32 4}
!74 = !{i32 1, !"min_enum_size", i32 4}
!75 = !{i32 8, !"PIC Level", i32 2}
!76 = !{i32 7, !"PIE Level", i32 2}
!77 = !{i32 7, !"frame-pointer", i32 2}
!78 = !{!"Debian clang version 19.1.7 (3+b1)"}
!79 = distinct !DISubprogram(name: "init", scope: !36, file: !36, line: 73, type: !80, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!80 = !DISubroutineType(types: !81)
!81 = !{null}
!82 = !DILocation(line: 75, column: 1, scope: !79)
!83 = distinct !DISubprogram(name: "fini", scope: !36, file: !36, line: 91, type: !80, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!84 = !DILocation(line: 93, column: 1, scope: !83)
!85 = distinct !DISubprogram(name: "cs", scope: !36, file: !36, line: 109, type: !80, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!86 = !DILocation(line: 111, column: 11, scope: !85)
!87 = !DILocation(line: 112, column: 11, scope: !85)
!88 = !DILocation(line: 113, column: 1, scope: !85)
!89 = distinct !DISubprogram(name: "check", scope: !36, file: !36, line: 115, type: !80, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!90 = !DILocation(line: 117, column: 5, scope: !91)
!91 = distinct !DILexicalBlock(scope: !92, file: !36, line: 117, column: 5)
!92 = distinct !DILexicalBlock(scope: !89, file: !36, line: 117, column: 5)
!93 = !DILocation(line: 117, column: 5, scope: !92)
!94 = !DILocation(line: 118, column: 5, scope: !95)
!95 = distinct !DILexicalBlock(scope: !96, file: !36, line: 118, column: 5)
!96 = distinct !DILexicalBlock(scope: !89, file: !36, line: 118, column: 5)
!97 = !DILocation(line: 118, column: 5, scope: !96)
!98 = !DILocation(line: 119, column: 1, scope: !89)
!99 = distinct !DISubprogram(name: "main", scope: !36, file: !36, line: 145, type: !100, scopeLine: 146, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !103)
!100 = !DISubroutineType(types: !101)
!101 = !{!102}
!102 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!103 = !{}
!104 = !DILocalVariable(name: "t", scope: !99, file: !36, line: 147, type: !105)
!105 = !DICompositeType(tag: DW_TAG_array_type, baseType: !106, size: 128, elements: !65)
!106 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !107, line: 27, baseType: !108)
!107 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!108 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!109 = !DILocation(line: 147, column: 15, scope: !99)
!110 = !DILocation(line: 154, column: 5, scope: !99)
!111 = !DILocalVariable(name: "i", scope: !112, file: !36, line: 156, type: !6)
!112 = distinct !DILexicalBlock(scope: !99, file: !36, line: 156, column: 5)
!113 = !DILocation(line: 156, column: 21, scope: !112)
!114 = !DILocation(line: 156, column: 10, scope: !112)
!115 = !DILocation(line: 156, column: 28, scope: !116)
!116 = distinct !DILexicalBlock(scope: !112, file: !36, line: 156, column: 5)
!117 = !DILocation(line: 156, column: 30, scope: !116)
!118 = !DILocation(line: 156, column: 5, scope: !112)
!119 = !DILocation(line: 157, column: 33, scope: !120)
!120 = distinct !DILexicalBlock(scope: !116, file: !36, line: 156, column: 47)
!121 = !DILocation(line: 157, column: 31, scope: !120)
!122 = !DILocation(line: 157, column: 53, scope: !120)
!123 = !DILocation(line: 157, column: 45, scope: !120)
!124 = !DILocation(line: 157, column: 15, scope: !120)
!125 = !DILocation(line: 158, column: 5, scope: !120)
!126 = !DILocation(line: 156, column: 43, scope: !116)
!127 = !DILocation(line: 156, column: 5, scope: !116)
!128 = distinct !{!128, !118, !129, !130}
!129 = !DILocation(line: 158, column: 5, scope: !112)
!130 = !{!"llvm.loop.mustprogress"}
!131 = !DILocation(line: 160, column: 5, scope: !99)
!132 = !DILocalVariable(name: "i", scope: !133, file: !36, line: 162, type: !6)
!133 = distinct !DILexicalBlock(scope: !99, file: !36, line: 162, column: 5)
!134 = !DILocation(line: 162, column: 21, scope: !133)
!135 = !DILocation(line: 162, column: 10, scope: !133)
!136 = !DILocation(line: 162, column: 28, scope: !137)
!137 = distinct !DILexicalBlock(scope: !133, file: !36, line: 162, column: 5)
!138 = !DILocation(line: 162, column: 30, scope: !137)
!139 = !DILocation(line: 162, column: 5, scope: !133)
!140 = !DILocation(line: 163, column: 30, scope: !141)
!141 = distinct !DILexicalBlock(scope: !137, file: !36, line: 162, column: 47)
!142 = !DILocation(line: 163, column: 28, scope: !141)
!143 = !DILocation(line: 163, column: 15, scope: !141)
!144 = !DILocation(line: 164, column: 5, scope: !141)
!145 = !DILocation(line: 162, column: 43, scope: !137)
!146 = !DILocation(line: 162, column: 5, scope: !137)
!147 = distinct !{!147, !139, !148, !130}
!148 = !DILocation(line: 164, column: 5, scope: !133)
!149 = !DILocation(line: 171, column: 5, scope: !99)
!150 = !DILocation(line: 172, column: 5, scope: !99)
!151 = !DILocation(line: 174, column: 5, scope: !99)
!152 = distinct !DISubprogram(name: "run", scope: !36, file: !36, line: 123, type: !153, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!153 = !DISubroutineType(types: !154)
!154 = !{!5, !5}
!155 = !DILocalVariable(name: "arg", arg: 1, scope: !152, file: !36, line: 123, type: !5)
!156 = !DILocation(line: 123, column: 11, scope: !152)
!157 = !DILocalVariable(name: "tid", scope: !152, file: !36, line: 125, type: !28)
!158 = !DILocation(line: 125, column: 15, scope: !152)
!159 = !DILocation(line: 125, column: 33, scope: !152)
!160 = !DILocation(line: 125, column: 21, scope: !152)
!161 = !DILocalVariable(name: "i", scope: !162, file: !36, line: 129, type: !102)
!162 = distinct !DILexicalBlock(scope: !152, file: !36, line: 129, column: 5)
!163 = !DILocation(line: 129, column: 14, scope: !162)
!164 = !DILocation(line: 129, column: 10, scope: !162)
!165 = !DILocation(line: 129, column: 21, scope: !166)
!166 = distinct !DILexicalBlock(scope: !162, file: !36, line: 129, column: 5)
!167 = !DILocation(line: 129, column: 23, scope: !166)
!168 = !DILocation(line: 129, column: 28, scope: !166)
!169 = !DILocation(line: 129, column: 31, scope: !166)
!170 = !DILocation(line: 0, scope: !166)
!171 = !DILocation(line: 129, column: 5, scope: !162)
!172 = !DILocalVariable(name: "j", scope: !173, file: !36, line: 133, type: !102)
!173 = distinct !DILexicalBlock(scope: !174, file: !36, line: 133, column: 9)
!174 = distinct !DILexicalBlock(scope: !166, file: !36, line: 129, column: 63)
!175 = !DILocation(line: 133, column: 18, scope: !173)
!176 = !DILocation(line: 133, column: 14, scope: !173)
!177 = !DILocation(line: 133, column: 25, scope: !178)
!178 = distinct !DILexicalBlock(scope: !173, file: !36, line: 133, column: 9)
!179 = !DILocation(line: 133, column: 27, scope: !178)
!180 = !DILocation(line: 133, column: 32, scope: !178)
!181 = !DILocation(line: 133, column: 35, scope: !178)
!182 = !DILocation(line: 0, scope: !178)
!183 = !DILocation(line: 133, column: 9, scope: !173)
!184 = !DILocation(line: 134, column: 21, scope: !185)
!185 = distinct !DILexicalBlock(scope: !178, file: !36, line: 133, column: 67)
!186 = !DILocation(line: 134, column: 13, scope: !185)
!187 = !DILocation(line: 135, column: 13, scope: !185)
!188 = !DILocation(line: 136, column: 9, scope: !185)
!189 = !DILocation(line: 133, column: 63, scope: !178)
!190 = !DILocation(line: 133, column: 9, scope: !178)
!191 = distinct !{!191, !183, !192, !130}
!192 = !DILocation(line: 136, column: 9, scope: !173)
!193 = !DILocalVariable(name: "j", scope: !194, file: !36, line: 137, type: !102)
!194 = distinct !DILexicalBlock(scope: !174, file: !36, line: 137, column: 9)
!195 = !DILocation(line: 137, column: 18, scope: !194)
!196 = !DILocation(line: 137, column: 14, scope: !194)
!197 = !DILocation(line: 137, column: 25, scope: !198)
!198 = distinct !DILexicalBlock(scope: !194, file: !36, line: 137, column: 9)
!199 = !DILocation(line: 137, column: 27, scope: !198)
!200 = !DILocation(line: 137, column: 32, scope: !198)
!201 = !DILocation(line: 137, column: 35, scope: !198)
!202 = !DILocation(line: 0, scope: !198)
!203 = !DILocation(line: 137, column: 9, scope: !194)
!204 = !DILocation(line: 138, column: 21, scope: !205)
!205 = distinct !DILexicalBlock(scope: !198, file: !36, line: 137, column: 67)
!206 = !DILocation(line: 138, column: 13, scope: !205)
!207 = !DILocation(line: 139, column: 9, scope: !205)
!208 = !DILocation(line: 137, column: 63, scope: !198)
!209 = !DILocation(line: 137, column: 9, scope: !198)
!210 = distinct !{!210, !203, !211, !130}
!211 = !DILocation(line: 139, column: 9, scope: !194)
!212 = !DILocation(line: 140, column: 5, scope: !174)
!213 = !DILocation(line: 129, column: 59, scope: !166)
!214 = !DILocation(line: 129, column: 5, scope: !166)
!215 = distinct !{!215, !171, !216, !130}
!216 = !DILocation(line: 140, column: 5, scope: !162)
!217 = !DILocation(line: 141, column: 5, scope: !152)
!218 = distinct !DISubprogram(name: "post", scope: !57, file: !57, line: 21, type: !80, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!219 = !DILocation(line: 24, column: 5, scope: !218)
!220 = !DILocation(line: 26, column: 1, scope: !218)
!221 = distinct !DISubprogram(name: "vatomic32_write_rlx", scope: !222, file: !222, line: 441, type: !223, scopeLine: 442, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!222 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0c3ec6df2f26018f35fe6ca81ab8f3c9")
!223 = !DISubroutineType(types: !224)
!224 = !{null, !225, !28}
!225 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 32)
!226 = !DILocalVariable(name: "a", arg: 1, scope: !221, file: !222, line: 441, type: !225)
!227 = !DILocation(line: 441, column: 34, scope: !221)
!228 = !DILocalVariable(name: "v", arg: 2, scope: !221, file: !222, line: 441, type: !28)
!229 = !DILocation(line: 441, column: 47, scope: !221)
!230 = !DILocation(line: 443, column: 5, scope: !221)
!231 = !{i64 2147950383}
!232 = !DILocation(line: 444, column: 23, scope: !221)
!233 = !DILocation(line: 444, column: 26, scope: !221)
!234 = !DILocation(line: 444, column: 30, scope: !221)
!235 = !DILocation(line: 444, column: 5, scope: !221)
!236 = !DILocation(line: 445, column: 5, scope: !221)
!237 = !{i64 2147950423}
!238 = !DILocation(line: 446, column: 1, scope: !221)
!239 = distinct !DISubprogram(name: "acquire", scope: !57, file: !57, line: 31, type: !240, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !103)
!240 = !DISubroutineType(types: !241)
!241 = !{null, !28}
!242 = !DILocalVariable(name: "tid", arg: 1, scope: !239, file: !57, line: 31, type: !28)
!243 = !DILocation(line: 31, column: 19, scope: !239)
!244 = !DILocation(line: 33, column: 35, scope: !239)
!245 = !DILocation(line: 33, column: 29, scope: !239)
!246 = !DILocation(line: 33, column: 41, scope: !239)
!247 = !DILocation(line: 33, column: 5, scope: !239)
!248 = !DILocation(line: 34, column: 1, scope: !239)
!249 = distinct !DISubprogram(name: "cnalock_acquire", scope: !13, file: !13, line: 73, type: !250, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!250 = !DISubroutineType(types: !251)
!251 = !{null, !252, !11, !28}
!252 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !58, size: 32)
!253 = !DILocalVariable(name: "lock", arg: 1, scope: !249, file: !13, line: 73, type: !252)
!254 = !DILocation(line: 73, column: 28, scope: !249)
!255 = !DILocalVariable(name: "me", arg: 2, scope: !249, file: !13, line: 73, type: !11)
!256 = !DILocation(line: 73, column: 46, scope: !249)
!257 = !DILocalVariable(name: "numa_node", arg: 3, scope: !249, file: !13, line: 73, type: !28)
!258 = !DILocation(line: 73, column: 60, scope: !249)
!259 = !DILocation(line: 75, column: 27, scope: !249)
!260 = !DILocation(line: 75, column: 31, scope: !249)
!261 = !DILocation(line: 75, column: 5, scope: !249)
!262 = !DILocation(line: 76, column: 27, scope: !249)
!263 = !DILocation(line: 76, column: 31, scope: !249)
!264 = !DILocation(line: 76, column: 5, scope: !249)
!265 = !DILocation(line: 77, column: 26, scope: !249)
!266 = !DILocation(line: 77, column: 30, scope: !249)
!267 = !DILocation(line: 77, column: 5, scope: !249)
!268 = !DILocalVariable(name: "tail", scope: !249, file: !13, line: 80, type: !11)
!269 = !DILocation(line: 80, column: 17, scope: !249)
!270 = !DILocation(line: 80, column: 41, scope: !249)
!271 = !DILocation(line: 80, column: 47, scope: !249)
!272 = !DILocation(line: 80, column: 53, scope: !249)
!273 = !DILocation(line: 80, column: 24, scope: !249)
!274 = !DILocation(line: 82, column: 10, scope: !275)
!275 = distinct !DILexicalBlock(scope: !249, file: !13, line: 82, column: 9)
!276 = !DILocation(line: 82, column: 9, scope: !249)
!277 = !DILocation(line: 83, column: 31, scope: !278)
!278 = distinct !DILexicalBlock(scope: !275, file: !13, line: 82, column: 16)
!279 = !DILocation(line: 83, column: 35, scope: !278)
!280 = !DILocation(line: 83, column: 9, scope: !278)
!281 = !DILocation(line: 84, column: 9, scope: !278)
!282 = !DILocation(line: 87, column: 26, scope: !249)
!283 = !DILocation(line: 87, column: 30, scope: !249)
!284 = !DILocation(line: 87, column: 36, scope: !249)
!285 = !DILocation(line: 87, column: 5, scope: !249)
!286 = !DILocation(line: 90, column: 27, scope: !249)
!287 = !DILocation(line: 90, column: 33, scope: !249)
!288 = !DILocation(line: 90, column: 39, scope: !249)
!289 = !DILocation(line: 90, column: 5, scope: !249)
!290 = !DILocation(line: 92, column: 31, scope: !249)
!291 = !DILocation(line: 92, column: 35, scope: !249)
!292 = !DILocation(line: 92, column: 5, scope: !249)
!293 = !DILocation(line: 93, column: 1, scope: !249)
!294 = distinct !DISubprogram(name: "release", scope: !57, file: !57, line: 37, type: !240, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !103)
!295 = !DILocalVariable(name: "tid", arg: 1, scope: !294, file: !57, line: 37, type: !28)
!296 = !DILocation(line: 37, column: 19, scope: !294)
!297 = !DILocation(line: 39, column: 35, scope: !294)
!298 = !DILocation(line: 39, column: 29, scope: !294)
!299 = !DILocation(line: 39, column: 41, scope: !294)
!300 = !DILocation(line: 39, column: 5, scope: !294)
!301 = !DILocation(line: 40, column: 1, scope: !294)
!302 = distinct !DISubprogram(name: "cnalock_release", scope: !13, file: !13, line: 169, type: !250, scopeLine: 170, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!303 = !DILocalVariable(name: "lock", arg: 1, scope: !302, file: !13, line: 169, type: !252)
!304 = !DILocation(line: 169, column: 28, scope: !302)
!305 = !DILocalVariable(name: "me", arg: 2, scope: !302, file: !13, line: 169, type: !11)
!306 = !DILocation(line: 169, column: 46, scope: !302)
!307 = !DILocalVariable(name: "numa_node", arg: 3, scope: !302, file: !13, line: 169, type: !28)
!308 = !DILocation(line: 169, column: 60, scope: !302)
!309 = !DILocalVariable(name: "next", scope: !302, file: !13, line: 171, type: !11)
!310 = !DILocation(line: 171, column: 17, scope: !302)
!311 = !DILocation(line: 171, column: 45, scope: !302)
!312 = !DILocation(line: 171, column: 49, scope: !302)
!313 = !DILocation(line: 171, column: 24, scope: !302)
!314 = !DILocalVariable(name: "spin", scope: !302, file: !13, line: 172, type: !11)
!315 = !DILocation(line: 172, column: 17, scope: !302)
!316 = !DILocation(line: 172, column: 45, scope: !302)
!317 = !DILocation(line: 172, column: 49, scope: !302)
!318 = !DILocation(line: 172, column: 24, scope: !302)
!319 = !DILocation(line: 174, column: 10, scope: !320)
!320 = distinct !DILexicalBlock(scope: !302, file: !13, line: 174, column: 9)
!321 = !DILocation(line: 174, column: 9, scope: !302)
!322 = !DILocation(line: 176, column: 13, scope: !323)
!323 = distinct !DILexicalBlock(scope: !324, file: !13, line: 176, column: 13)
!324 = distinct !DILexicalBlock(scope: !320, file: !13, line: 174, column: 16)
!325 = !DILocation(line: 176, column: 18, scope: !323)
!326 = !DILocation(line: 176, column: 13, scope: !324)
!327 = !DILocation(line: 179, column: 41, scope: !328)
!328 = distinct !DILexicalBlock(scope: !329, file: !13, line: 179, column: 17)
!329 = distinct !DILexicalBlock(scope: !323, file: !13, line: 176, column: 32)
!330 = !DILocation(line: 179, column: 47, scope: !328)
!331 = !DILocation(line: 179, column: 53, scope: !328)
!332 = !DILocation(line: 179, column: 17, scope: !328)
!333 = !DILocation(line: 179, column: 66, scope: !328)
!334 = !DILocation(line: 179, column: 63, scope: !328)
!335 = !DILocation(line: 179, column: 17, scope: !329)
!336 = !DILocation(line: 180, column: 17, scope: !337)
!337 = distinct !DILexicalBlock(scope: !328, file: !13, line: 179, column: 70)
!338 = !DILocation(line: 182, column: 9, scope: !329)
!339 = !DILocalVariable(name: "sec_tail", scope: !340, file: !13, line: 183, type: !11)
!340 = distinct !DILexicalBlock(scope: !323, file: !13, line: 182, column: 16)
!341 = !DILocation(line: 183, column: 25, scope: !340)
!342 = !DILocation(line: 183, column: 36, scope: !340)
!343 = !DILocalVariable(name: "sec_head", scope: !340, file: !13, line: 185, type: !11)
!344 = !DILocation(line: 185, column: 25, scope: !340)
!345 = !DILocation(line: 185, column: 57, scope: !340)
!346 = !DILocation(line: 185, column: 67, scope: !340)
!347 = !DILocation(line: 185, column: 36, scope: !340)
!348 = !DILocation(line: 188, column: 41, scope: !349)
!349 = distinct !DILexicalBlock(scope: !340, file: !13, line: 188, column: 17)
!350 = !DILocation(line: 188, column: 47, scope: !349)
!351 = !DILocation(line: 188, column: 53, scope: !349)
!352 = !DILocation(line: 188, column: 57, scope: !349)
!353 = !DILocation(line: 188, column: 17, scope: !349)
!354 = !DILocation(line: 188, column: 70, scope: !349)
!355 = !DILocation(line: 188, column: 67, scope: !349)
!356 = !DILocation(line: 188, column: 17, scope: !340)
!357 = !DILocation(line: 190, column: 39, scope: !358)
!358 = distinct !DILexicalBlock(scope: !349, file: !13, line: 188, column: 74)
!359 = !DILocation(line: 190, column: 49, scope: !358)
!360 = !DILocation(line: 190, column: 17, scope: !358)
!361 = !DILocation(line: 191, column: 17, scope: !358)
!362 = !DILocation(line: 194, column: 35, scope: !340)
!363 = !DILocation(line: 194, column: 45, scope: !340)
!364 = !DILocation(line: 194, column: 51, scope: !340)
!365 = !DILocation(line: 194, column: 13, scope: !340)
!366 = !DILocation(line: 196, column: 42, scope: !324)
!367 = !DILocation(line: 196, column: 46, scope: !324)
!368 = !DILocation(line: 196, column: 16, scope: !324)
!369 = !DILocation(line: 196, column: 14, scope: !324)
!370 = !DILocation(line: 197, column: 5, scope: !324)
!371 = !DILocalVariable(name: "succ", scope: !302, file: !13, line: 198, type: !11)
!372 = !DILocation(line: 198, column: 17, scope: !302)
!373 = !DILocalVariable(name: "value", scope: !302, file: !13, line: 199, type: !5)
!374 = !DILocation(line: 199, column: 11, scope: !302)
!375 = !DILocalVariable(name: "keep_lock", scope: !302, file: !13, line: 201, type: !28)
!376 = !DILocation(line: 201, column: 15, scope: !302)
!377 = !DILocation(line: 201, column: 27, scope: !302)
!378 = !DILocation(line: 202, column: 9, scope: !379)
!379 = distinct !DILexicalBlock(scope: !302, file: !13, line: 202, column: 9)
!380 = !DILocation(line: 202, column: 9, scope: !302)
!381 = !DILocation(line: 203, column: 40, scope: !382)
!382 = distinct !DILexicalBlock(scope: !379, file: !13, line: 202, column: 20)
!383 = !DILocation(line: 203, column: 44, scope: !382)
!384 = !DILocation(line: 203, column: 16, scope: !382)
!385 = !DILocation(line: 203, column: 14, scope: !382)
!386 = !DILocation(line: 204, column: 37, scope: !382)
!387 = !DILocation(line: 204, column: 41, scope: !382)
!388 = !DILocation(line: 204, column: 16, scope: !382)
!389 = !DILocation(line: 204, column: 14, scope: !382)
!390 = !DILocation(line: 206, column: 5, scope: !382)
!391 = !DILocation(line: 208, column: 9, scope: !392)
!392 = distinct !DILexicalBlock(scope: !302, file: !13, line: 208, column: 9)
!393 = !DILocation(line: 208, column: 19, scope: !392)
!394 = !DILocation(line: 208, column: 22, scope: !392)
!395 = !DILocation(line: 208, column: 9, scope: !302)
!396 = !DILocation(line: 209, column: 17, scope: !397)
!397 = distinct !DILexicalBlock(scope: !392, file: !13, line: 208, column: 28)
!398 = !DILocation(line: 209, column: 15, scope: !397)
!399 = !DILocation(line: 210, column: 5, scope: !397)
!400 = !DILocation(line: 210, column: 16, scope: !401)
!401 = distinct !DILexicalBlock(scope: !392, file: !13, line: 210, column: 16)
!402 = !DILocation(line: 210, column: 21, scope: !401)
!403 = !DILocation(line: 210, column: 16, scope: !392)
!404 = !DILocation(line: 214, column: 37, scope: !405)
!405 = distinct !DILexicalBlock(scope: !401, file: !13, line: 210, column: 40)
!406 = !DILocation(line: 214, column: 43, scope: !405)
!407 = !DILocation(line: 214, column: 49, scope: !405)
!408 = !DILocation(line: 214, column: 16, scope: !405)
!409 = !DILocation(line: 214, column: 14, scope: !405)
!410 = !DILocation(line: 215, column: 5, scope: !405)
!411 = !DILocation(line: 216, column: 16, scope: !412)
!412 = distinct !DILexicalBlock(scope: !401, file: !13, line: 215, column: 12)
!413 = !DILocation(line: 216, column: 14, scope: !412)
!414 = !DILocation(line: 219, column: 27, scope: !302)
!415 = !DILocation(line: 219, column: 33, scope: !302)
!416 = !DILocation(line: 219, column: 39, scope: !302)
!417 = !DILocation(line: 219, column: 5, scope: !302)
!418 = !DILocation(line: 220, column: 1, scope: !302)
!419 = distinct !DISubprogram(name: "vatomicptr_write_rlx", scope: !222, file: !222, line: 558, type: !420, scopeLine: 559, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!420 = !DISubroutineType(types: !421)
!421 = !{null, !422, !5}
!422 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 32)
!423 = !DILocalVariable(name: "a", arg: 1, scope: !419, file: !222, line: 558, type: !422)
!424 = !DILocation(line: 558, column: 36, scope: !419)
!425 = !DILocalVariable(name: "v", arg: 2, scope: !419, file: !222, line: 558, type: !5)
!426 = !DILocation(line: 558, column: 45, scope: !419)
!427 = !DILocation(line: 560, column: 5, scope: !419)
!428 = !{i64 2147951085}
!429 = !DILocation(line: 561, column: 23, scope: !419)
!430 = !DILocation(line: 561, column: 26, scope: !419)
!431 = !DILocation(line: 561, column: 30, scope: !419)
!432 = !DILocation(line: 561, column: 5, scope: !419)
!433 = !DILocation(line: 562, column: 5, scope: !419)
!434 = !{i64 2147951125}
!435 = !DILocation(line: 563, column: 1, scope: !419)
!436 = distinct !DISubprogram(name: "vatomicptr_xchg", scope: !222, file: !222, line: 875, type: !437, scopeLine: 876, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!437 = !DISubroutineType(types: !438)
!438 = !{!5, !422, !5}
!439 = !DILocalVariable(name: "a", arg: 1, scope: !436, file: !222, line: 875, type: !422)
!440 = !DILocation(line: 875, column: 31, scope: !436)
!441 = !DILocalVariable(name: "v", arg: 2, scope: !436, file: !222, line: 875, type: !5)
!442 = !DILocation(line: 875, column: 40, scope: !436)
!443 = !DILocation(line: 877, column: 5, scope: !436)
!444 = !{i64 2147952723}
!445 = !DILocalVariable(name: "tmp", scope: !436, file: !222, line: 878, type: !5)
!446 = !DILocation(line: 878, column: 11, scope: !436)
!447 = !DILocation(line: 879, column: 38, scope: !436)
!448 = !DILocation(line: 879, column: 41, scope: !436)
!449 = !DILocation(line: 879, column: 53, scope: !436)
!450 = !DILocation(line: 879, column: 17, scope: !436)
!451 = !DILocation(line: 880, column: 5, scope: !436)
!452 = !{i64 2147952763}
!453 = !DILocation(line: 881, column: 12, scope: !436)
!454 = !DILocation(line: 881, column: 5, scope: !436)
!455 = distinct !DISubprogram(name: "vatomicptr_write_rel", scope: !222, file: !222, line: 545, type: !420, scopeLine: 546, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!456 = !DILocalVariable(name: "a", arg: 1, scope: !455, file: !222, line: 545, type: !422)
!457 = !DILocation(line: 545, column: 36, scope: !455)
!458 = !DILocalVariable(name: "v", arg: 2, scope: !455, file: !222, line: 545, type: !5)
!459 = !DILocation(line: 545, column: 45, scope: !455)
!460 = !DILocation(line: 547, column: 5, scope: !455)
!461 = !{i64 2147951007}
!462 = !DILocation(line: 548, column: 23, scope: !455)
!463 = !DILocation(line: 548, column: 26, scope: !455)
!464 = !DILocation(line: 548, column: 30, scope: !455)
!465 = !DILocation(line: 548, column: 5, scope: !455)
!466 = !DILocation(line: 549, column: 5, scope: !455)
!467 = !{i64 2147951047}
!468 = !DILocation(line: 550, column: 1, scope: !455)
!469 = distinct !DISubprogram(name: "vatomicptr_await_neq_acq", scope: !470, file: !470, line: 4343, type: !471, scopeLine: 4344, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!470 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!471 = !DISubroutineType(types: !472)
!472 = !{!5, !473, !5}
!473 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !474, size: 32)
!474 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !17)
!475 = !DILocalVariable(name: "a", arg: 1, scope: !469, file: !470, line: 4343, type: !473)
!476 = !DILocation(line: 4343, column: 46, scope: !469)
!477 = !DILocalVariable(name: "c", arg: 2, scope: !469, file: !470, line: 4343, type: !5)
!478 = !DILocation(line: 4343, column: 55, scope: !469)
!479 = !DILocalVariable(name: "cur", scope: !469, file: !470, line: 4345, type: !5)
!480 = !DILocation(line: 4345, column: 11, scope: !469)
!481 = !DILocalVariable(name: "tmp", scope: !482, file: !470, line: 4346, type: !102)
!482 = distinct !DILexicalBlock(scope: !469, file: !470, line: 4346, column: 5)
!483 = !DILocation(line: 4346, column: 5, scope: !482)
!484 = !DILocation(line: 4346, column: 5, scope: !485)
!485 = distinct !DILexicalBlock(scope: !482, file: !470, line: 4346, column: 5)
!486 = !DILocation(line: 4347, column: 9, scope: !487)
!487 = distinct !DILexicalBlock(scope: !485, file: !470, line: 4346, column: 60)
!488 = !DILocation(line: 4347, column: 9, scope: !489)
!489 = distinct !DILexicalBlock(scope: !487, file: !470, line: 4347, column: 9)
!490 = distinct !{!490, !483, !491, !130}
!491 = !DILocation(line: 4348, column: 5, scope: !482)
!492 = !DILocation(line: 4349, column: 12, scope: !469)
!493 = !DILocation(line: 4349, column: 5, scope: !469)
!494 = distinct !DISubprogram(name: "vatomicptr_read_acq", scope: !222, file: !222, line: 305, type: !495, scopeLine: 306, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!495 = !DISubroutineType(types: !496)
!496 = !{!5, !473}
!497 = !DILocalVariable(name: "a", arg: 1, scope: !494, file: !222, line: 305, type: !473)
!498 = !DILocation(line: 305, column: 41, scope: !494)
!499 = !DILocation(line: 307, column: 5, scope: !494)
!500 = !{i64 2147949603}
!501 = !DILocalVariable(name: "tmp", scope: !494, file: !222, line: 308, type: !5)
!502 = !DILocation(line: 308, column: 11, scope: !494)
!503 = !DILocation(line: 308, column: 42, scope: !494)
!504 = !DILocation(line: 308, column: 45, scope: !494)
!505 = !DILocation(line: 308, column: 25, scope: !494)
!506 = !DILocation(line: 309, column: 5, scope: !494)
!507 = !{i64 2147949643}
!508 = !DILocation(line: 310, column: 12, scope: !494)
!509 = !DILocation(line: 310, column: 5, scope: !494)
!510 = distinct !DISubprogram(name: "vatomicptr_read_rlx", scope: !222, file: !222, line: 319, type: !495, scopeLine: 320, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!511 = !DILocalVariable(name: "a", arg: 1, scope: !510, file: !222, line: 319, type: !473)
!512 = !DILocation(line: 319, column: 41, scope: !510)
!513 = !DILocation(line: 321, column: 5, scope: !510)
!514 = !{i64 2147949681}
!515 = !DILocalVariable(name: "tmp", scope: !510, file: !222, line: 322, type: !5)
!516 = !DILocation(line: 322, column: 11, scope: !510)
!517 = !DILocation(line: 322, column: 42, scope: !510)
!518 = !DILocation(line: 322, column: 45, scope: !510)
!519 = !DILocation(line: 322, column: 25, scope: !510)
!520 = !DILocation(line: 323, column: 5, scope: !510)
!521 = !{i64 2147949721}
!522 = !DILocation(line: 324, column: 12, scope: !510)
!523 = !DILocation(line: 324, column: 5, scope: !510)
!524 = distinct !DISubprogram(name: "vatomicptr_cmpxchg_rel", scope: !222, file: !222, line: 1291, type: !525, scopeLine: 1292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!525 = !DISubroutineType(types: !526)
!526 = !{!5, !422, !5, !5}
!527 = !DILocalVariable(name: "a", arg: 1, scope: !524, file: !222, line: 1291, type: !422)
!528 = !DILocation(line: 1291, column: 38, scope: !524)
!529 = !DILocalVariable(name: "e", arg: 2, scope: !524, file: !222, line: 1291, type: !5)
!530 = !DILocation(line: 1291, column: 47, scope: !524)
!531 = !DILocalVariable(name: "v", arg: 3, scope: !524, file: !222, line: 1291, type: !5)
!532 = !DILocation(line: 1291, column: 56, scope: !524)
!533 = !DILocalVariable(name: "exp", scope: !524, file: !222, line: 1293, type: !5)
!534 = !DILocation(line: 1293, column: 11, scope: !524)
!535 = !DILocation(line: 1293, column: 25, scope: !524)
!536 = !DILocation(line: 1294, column: 5, scope: !524)
!537 = !{i64 2147954795}
!538 = !DILocation(line: 1295, column: 34, scope: !524)
!539 = !DILocation(line: 1295, column: 37, scope: !524)
!540 = !DILocation(line: 1295, column: 55, scope: !524)
!541 = !DILocation(line: 1295, column: 5, scope: !524)
!542 = !DILocation(line: 1297, column: 5, scope: !524)
!543 = !{i64 2147954837}
!544 = !DILocation(line: 1298, column: 12, scope: !524)
!545 = !DILocation(line: 1298, column: 5, scope: !524)
!546 = distinct !DISubprogram(name: "vatomicptr_xchg_rlx", scope: !222, file: !222, line: 920, type: !437, scopeLine: 921, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!547 = !DILocalVariable(name: "a", arg: 1, scope: !546, file: !222, line: 920, type: !422)
!548 = !DILocation(line: 920, column: 35, scope: !546)
!549 = !DILocalVariable(name: "v", arg: 2, scope: !546, file: !222, line: 920, type: !5)
!550 = !DILocation(line: 920, column: 44, scope: !546)
!551 = !DILocation(line: 922, column: 5, scope: !546)
!552 = !{i64 2147952957}
!553 = !DILocalVariable(name: "tmp", scope: !546, file: !222, line: 923, type: !5)
!554 = !DILocation(line: 923, column: 11, scope: !546)
!555 = !DILocation(line: 924, column: 38, scope: !546)
!556 = !DILocation(line: 924, column: 41, scope: !546)
!557 = !DILocation(line: 924, column: 53, scope: !546)
!558 = !DILocation(line: 924, column: 17, scope: !546)
!559 = !DILocation(line: 925, column: 5, scope: !546)
!560 = !{i64 2147952997}
!561 = !DILocation(line: 926, column: 12, scope: !546)
!562 = !DILocation(line: 926, column: 5, scope: !546)
!563 = distinct !DISubprogram(name: "_cnalock_keep_lock_local", scope: !13, file: !13, line: 101, type: !564, scopeLine: 102, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!564 = !DISubroutineType(types: !565)
!565 = !{!28}
!566 = !DILocation(line: 104, column: 12, scope: !563)
!567 = !DILocation(line: 104, column: 5, scope: !563)
!568 = distinct !DISubprogram(name: "_cnalock_find_successor", scope: !13, file: !13, line: 118, type: !569, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!569 = !DISubroutineType(types: !570)
!570 = !{!11, !11, !28}
!571 = !DILocalVariable(name: "me", arg: 1, scope: !568, file: !13, line: 118, type: !11)
!572 = !DILocation(line: 118, column: 37, scope: !568)
!573 = !DILocalVariable(name: "numa_node", arg: 2, scope: !568, file: !13, line: 118, type: !28)
!574 = !DILocation(line: 118, column: 51, scope: !568)
!575 = !DILocalVariable(name: "next", scope: !568, file: !13, line: 120, type: !11)
!576 = !DILocation(line: 120, column: 17, scope: !568)
!577 = !DILocation(line: 120, column: 46, scope: !568)
!578 = !DILocation(line: 120, column: 50, scope: !568)
!579 = !DILocation(line: 120, column: 25, scope: !568)
!580 = !DILocalVariable(name: "my_node", scope: !568, file: !13, line: 121, type: !28)
!581 = !DILocation(line: 121, column: 15, scope: !568)
!582 = !DILocation(line: 121, column: 45, scope: !568)
!583 = !DILocation(line: 121, column: 49, scope: !568)
!584 = !DILocation(line: 121, column: 25, scope: !568)
!585 = !DILocation(line: 122, column: 9, scope: !586)
!586 = distinct !DILexicalBlock(scope: !568, file: !13, line: 122, column: 9)
!587 = !DILocation(line: 122, column: 17, scope: !586)
!588 = !DILocation(line: 122, column: 9, scope: !568)
!589 = !DILocation(line: 123, column: 19, scope: !590)
!590 = distinct !DILexicalBlock(scope: !586, file: !13, line: 122, column: 40)
!591 = !DILocation(line: 123, column: 17, scope: !590)
!592 = !DILocation(line: 124, column: 5, scope: !590)
!593 = !DILocalVariable(name: "sec_head", scope: !568, file: !13, line: 126, type: !11)
!594 = !DILocation(line: 126, column: 17, scope: !568)
!595 = !DILocation(line: 126, column: 28, scope: !568)
!596 = !DILocalVariable(name: "sec_tail", scope: !568, file: !13, line: 127, type: !11)
!597 = !DILocation(line: 127, column: 17, scope: !568)
!598 = !DILocation(line: 127, column: 28, scope: !568)
!599 = !DILocalVariable(name: "cur", scope: !568, file: !13, line: 129, type: !11)
!600 = !DILocation(line: 129, column: 17, scope: !568)
!601 = !DILocation(line: 132, column: 21, scope: !602)
!602 = distinct !DILexicalBlock(scope: !568, file: !13, line: 132, column: 5)
!603 = !DILocation(line: 132, column: 19, scope: !602)
!604 = !DILocation(line: 132, column: 10, scope: !602)
!605 = !DILocation(line: 132, column: 27, scope: !606)
!606 = distinct !DILexicalBlock(scope: !602, file: !13, line: 132, column: 5)
!607 = !DILocation(line: 132, column: 31, scope: !606)
!608 = !DILocation(line: 132, column: 54, scope: !606)
!609 = !DILocation(line: 132, column: 59, scope: !606)
!610 = !DILocation(line: 132, column: 34, scope: !606)
!611 = !DILocation(line: 132, column: 68, scope: !606)
!612 = !DILocation(line: 132, column: 65, scope: !606)
!613 = !DILocation(line: 0, scope: !606)
!614 = !DILocation(line: 132, column: 5, scope: !602)
!615 = !DILocation(line: 133, column: 66, scope: !616)
!616 = distinct !DILexicalBlock(scope: !606, file: !13, line: 133, column: 65)
!617 = !DILocation(line: 133, column: 21, scope: !606)
!618 = !DILocation(line: 133, column: 19, scope: !606)
!619 = !DILocation(line: 133, column: 53, scope: !606)
!620 = !DILocation(line: 133, column: 58, scope: !606)
!621 = !DILocation(line: 133, column: 32, scope: !606)
!622 = !DILocation(line: 133, column: 30, scope: !606)
!623 = !DILocation(line: 132, column: 5, scope: !606)
!624 = distinct !{!624, !614, !625, !130}
!625 = !DILocation(line: 133, column: 66, scope: !602)
!626 = !DILocation(line: 135, column: 10, scope: !627)
!627 = distinct !DILexicalBlock(scope: !568, file: !13, line: 135, column: 9)
!628 = !DILocation(line: 135, column: 9, scope: !568)
!629 = !DILocation(line: 136, column: 9, scope: !630)
!630 = distinct !DILexicalBlock(scope: !627, file: !13, line: 135, column: 15)
!631 = !DILocation(line: 139, column: 9, scope: !632)
!632 = distinct !DILexicalBlock(scope: !568, file: !13, line: 139, column: 9)
!633 = !DILocation(line: 139, column: 16, scope: !632)
!634 = !DILocation(line: 139, column: 13, scope: !632)
!635 = !DILocation(line: 139, column: 9, scope: !568)
!636 = !DILocation(line: 140, column: 16, scope: !637)
!637 = distinct !DILexicalBlock(scope: !632, file: !13, line: 139, column: 22)
!638 = !DILocation(line: 140, column: 9, scope: !637)
!639 = !DILocalVariable(name: "spin", scope: !568, file: !13, line: 143, type: !11)
!640 = !DILocation(line: 143, column: 17, scope: !568)
!641 = !DILocation(line: 143, column: 45, scope: !568)
!642 = !DILocation(line: 143, column: 49, scope: !568)
!643 = !DILocation(line: 143, column: 24, scope: !568)
!644 = !DILocation(line: 145, column: 9, scope: !645)
!645 = distinct !DILexicalBlock(scope: !568, file: !13, line: 145, column: 9)
!646 = !DILocation(line: 145, column: 14, scope: !645)
!647 = !DILocation(line: 145, column: 9, scope: !568)
!648 = !DILocalVariable(name: "origSecHead", scope: !649, file: !13, line: 151, type: !11)
!649 = distinct !DILexicalBlock(scope: !645, file: !13, line: 145, column: 33)
!650 = !DILocation(line: 151, column: 21, scope: !649)
!651 = !DILocation(line: 151, column: 56, scope: !649)
!652 = !DILocation(line: 151, column: 62, scope: !649)
!653 = !DILocation(line: 151, column: 68, scope: !649)
!654 = !DILocation(line: 151, column: 35, scope: !649)
!655 = !DILocation(line: 152, column: 35, scope: !649)
!656 = !DILocation(line: 152, column: 33, scope: !649)
!657 = !DILocation(line: 153, column: 5, scope: !649)
!658 = !DILocation(line: 155, column: 27, scope: !568)
!659 = !DILocation(line: 155, column: 37, scope: !568)
!660 = !DILocation(line: 155, column: 43, scope: !568)
!661 = !DILocation(line: 155, column: 5, scope: !568)
!662 = !DILocation(line: 156, column: 27, scope: !568)
!663 = !DILocation(line: 156, column: 31, scope: !568)
!664 = !DILocation(line: 156, column: 37, scope: !568)
!665 = !DILocation(line: 156, column: 5, scope: !568)
!666 = !DILocation(line: 158, column: 12, scope: !568)
!667 = !DILocation(line: 158, column: 5, scope: !568)
!668 = !DILocation(line: 159, column: 1, scope: !568)
!669 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !222, file: !222, line: 193, type: !670, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!670 = !DISubroutineType(types: !671)
!671 = !{!28, !672}
!672 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !673, size: 32)
!673 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !24)
!674 = !DILocalVariable(name: "a", arg: 1, scope: !669, file: !222, line: 193, type: !672)
!675 = !DILocation(line: 193, column: 39, scope: !669)
!676 = !DILocation(line: 195, column: 5, scope: !669)
!677 = !{i64 2147948979}
!678 = !DILocalVariable(name: "tmp", scope: !669, file: !222, line: 196, type: !28)
!679 = !DILocation(line: 196, column: 15, scope: !669)
!680 = !DILocation(line: 196, column: 49, scope: !669)
!681 = !DILocation(line: 196, column: 52, scope: !669)
!682 = !DILocation(line: 196, column: 32, scope: !669)
!683 = !DILocation(line: 197, column: 5, scope: !669)
!684 = !{i64 2147949019}
!685 = !DILocation(line: 198, column: 12, scope: !669)
!686 = !DILocation(line: 198, column: 5, scope: !669)
