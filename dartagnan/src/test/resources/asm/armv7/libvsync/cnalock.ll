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
@.str.1 = private unnamed_addr constant [46 x i8] c"/opt/libvsync/include/test/boilerplate/lock.h\00", align 1, !dbg !41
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
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 100, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !90
  unreachable, !dbg !90

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !94
  %8 = icmp eq i32 %7, 4, !dbg !94
  br i1 %8, label %9, label %10, !dbg !97

9:                                                ; preds = %6
  br label %11, !dbg !97

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 101, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !94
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
  call void @verification_loop_bound(i32 noundef 5), !dbg !111
    #dbg_declare(ptr %3, !112, !DIExpression(), !114)
  store i32 0, ptr %3, align 4, !dbg !114
  br label %5, !dbg !115

5:                                                ; preds = %14, %0
  %6 = load i32, ptr %3, align 4, !dbg !116
  %7 = icmp ult i32 %6, 4, !dbg !118
  br i1 %7, label %8, label %17, !dbg !119

8:                                                ; preds = %5
  %9 = load i32, ptr %3, align 4, !dbg !120
  %10 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %9, !dbg !122
  %11 = load i32, ptr %3, align 4, !dbg !123
  %12 = inttoptr i32 %11 to ptr, !dbg !124
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #5, !dbg !125
  br label %14, !dbg !126

14:                                               ; preds = %8
  %15 = load i32, ptr %3, align 4, !dbg !127
  %16 = add i32 %15, 1, !dbg !127
  store i32 %16, ptr %3, align 4, !dbg !127
  br label %5, !dbg !128, !llvm.loop !129

17:                                               ; preds = %5
  call void @post(), !dbg !132
  call void @verification_loop_bound(i32 noundef 5), !dbg !133
    #dbg_declare(ptr %4, !134, !DIExpression(), !136)
  store i32 0, ptr %4, align 4, !dbg !136
  br label %18, !dbg !137

18:                                               ; preds = %26, %17
  %19 = load i32, ptr %4, align 4, !dbg !138
  %20 = icmp ult i32 %19, 4, !dbg !140
  br i1 %20, label %21, label %29, !dbg !141

21:                                               ; preds = %18
  %22 = load i32, ptr %4, align 4, !dbg !142
  %23 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %22, !dbg !144
  %24 = load i32, ptr %23, align 4, !dbg !144
  %25 = call i32 @pthread_join(i32 noundef %24, ptr noundef null), !dbg !145
  br label %26, !dbg !146

26:                                               ; preds = %21
  %27 = load i32, ptr %4, align 4, !dbg !147
  %28 = add i32 %27, 1, !dbg !147
  store i32 %28, ptr %4, align 4, !dbg !147
  br label %18, !dbg !148, !llvm.loop !149

29:                                               ; preds = %18
  call void @check(), !dbg !151
  call void @fini(), !dbg !152
  ret i32 0, !dbg !153
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_loop_bound(i32 noundef %0) #0 !dbg !154 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !158, !DIExpression(), !159)
  %3 = load i32, ptr %2, align 4, !dbg !160
  call void @__VERIFIER_loop_bound(i32 noundef %3), !dbg !161
  ret void, !dbg !162
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define internal ptr @run(ptr noundef %0) #0 !dbg !163 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !166, !DIExpression(), !167)
    #dbg_declare(ptr %3, !168, !DIExpression(), !169)
  %7 = load ptr, ptr %2, align 4, !dbg !170
  %8 = ptrtoint ptr %7 to i32, !dbg !171
  store i32 %8, ptr %3, align 4, !dbg !169
  call void @verification_loop_bound(i32 noundef 2), !dbg !172
    #dbg_declare(ptr %4, !173, !DIExpression(), !175)
  store i32 0, ptr %4, align 4, !dbg !175
  br label %9, !dbg !176

9:                                                ; preds = %64, %1
  %10 = load i32, ptr %4, align 4, !dbg !177
  %11 = icmp eq i32 %10, 0, !dbg !179
  br i1 %11, label %21, label %12, !dbg !180

12:                                               ; preds = %9
  %13 = load i32, ptr %4, align 4, !dbg !181
  %14 = icmp eq i32 %13, 1, !dbg !181
  br i1 %14, label %15, label %19, !dbg !181

15:                                               ; preds = %12
  %16 = load i32, ptr %3, align 4, !dbg !181
  %17 = add i32 %16, 1, !dbg !181
  %18 = icmp ult i32 %17, 1, !dbg !181
  br label %19

19:                                               ; preds = %15, %12
  %20 = phi i1 [ false, %12 ], [ %18, %15 ], !dbg !182
  br label %21, !dbg !180

21:                                               ; preds = %19, %9
  %22 = phi i1 [ true, %9 ], [ %20, %19 ]
  br i1 %22, label %23, label %67, !dbg !183

23:                                               ; preds = %21
  call void @verification_loop_bound(i32 noundef 2), !dbg !184
    #dbg_declare(ptr %5, !186, !DIExpression(), !188)
  store i32 0, ptr %5, align 4, !dbg !188
  br label %24, !dbg !189

24:                                               ; preds = %40, %23
  %25 = load i32, ptr %5, align 4, !dbg !190
  %26 = icmp eq i32 %25, 0, !dbg !192
  br i1 %26, label %36, label %27, !dbg !193

27:                                               ; preds = %24
  %28 = load i32, ptr %5, align 4, !dbg !194
  %29 = icmp eq i32 %28, 1, !dbg !194
  br i1 %29, label %30, label %34, !dbg !194

30:                                               ; preds = %27
  %31 = load i32, ptr %3, align 4, !dbg !194
  %32 = add i32 %31, 1, !dbg !194
  %33 = icmp ult i32 %32, 1, !dbg !194
  br label %34

34:                                               ; preds = %30, %27
  %35 = phi i1 [ false, %27 ], [ %33, %30 ], !dbg !195
  br label %36, !dbg !193

36:                                               ; preds = %34, %24
  %37 = phi i1 [ true, %24 ], [ %35, %34 ]
  br i1 %37, label %38, label %43, !dbg !196

38:                                               ; preds = %36
  %39 = load i32, ptr %3, align 4, !dbg !197
  call void @acquire(i32 noundef %39), !dbg !199
  call void @cs(), !dbg !200
  br label %40, !dbg !201

40:                                               ; preds = %38
  %41 = load i32, ptr %5, align 4, !dbg !202
  %42 = add nsw i32 %41, 1, !dbg !202
  store i32 %42, ptr %5, align 4, !dbg !202
  br label %24, !dbg !203, !llvm.loop !204

43:                                               ; preds = %36
  call void @verification_loop_bound(i32 noundef 2), !dbg !206
    #dbg_declare(ptr %6, !207, !DIExpression(), !209)
  store i32 0, ptr %6, align 4, !dbg !209
  br label %44, !dbg !210

44:                                               ; preds = %60, %43
  %45 = load i32, ptr %6, align 4, !dbg !211
  %46 = icmp eq i32 %45, 0, !dbg !213
  br i1 %46, label %56, label %47, !dbg !214

47:                                               ; preds = %44
  %48 = load i32, ptr %6, align 4, !dbg !215
  %49 = icmp eq i32 %48, 1, !dbg !215
  br i1 %49, label %50, label %54, !dbg !215

50:                                               ; preds = %47
  %51 = load i32, ptr %3, align 4, !dbg !215
  %52 = add i32 %51, 1, !dbg !215
  %53 = icmp ult i32 %52, 1, !dbg !215
  br label %54

54:                                               ; preds = %50, %47
  %55 = phi i1 [ false, %47 ], [ %53, %50 ], !dbg !216
  br label %56, !dbg !214

56:                                               ; preds = %54, %44
  %57 = phi i1 [ true, %44 ], [ %55, %54 ]
  br i1 %57, label %58, label %63, !dbg !217

58:                                               ; preds = %56
  %59 = load i32, ptr %3, align 4, !dbg !218
  call void @release(i32 noundef %59), !dbg !220
  br label %60, !dbg !221

60:                                               ; preds = %58
  %61 = load i32, ptr %6, align 4, !dbg !222
  %62 = add nsw i32 %61, 1, !dbg !222
  store i32 %62, ptr %6, align 4, !dbg !222
  br label %44, !dbg !223, !llvm.loop !224

63:                                               ; preds = %56
  br label %64, !dbg !226

64:                                               ; preds = %63
  %65 = load i32, ptr %4, align 4, !dbg !227
  %66 = add nsw i32 %65, 1, !dbg !227
  store i32 %66, ptr %4, align 4, !dbg !227
  br label %9, !dbg !228, !llvm.loop !229

67:                                               ; preds = %21
  ret ptr null, !dbg !231
}

; Function Attrs: noinline nounwind optnone
define dso_local void @post() #0 !dbg !232 {
  call void @vatomic32_write_rlx(ptr noundef @rand, i32 noundef 1), !dbg !233
  ret void, !dbg !234
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !235 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !240, !DIExpression(), !241)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !242, !DIExpression(), !243)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !244, !srcloc !245
  %6 = load ptr, ptr %3, align 4, !dbg !246
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !247
  %8 = load i32, ptr %4, align 4, !dbg !248
  store i32 %8, ptr %5, align 4, !dbg !249
  %9 = load i32, ptr %5, align 4, !dbg !249
  store atomic i32 %9, ptr %7 monotonic, align 4, !dbg !249
  call void asm sideeffect "", "~{memory}"() #5, !dbg !250, !srcloc !251
  ret void, !dbg !252
}

; Function Attrs: noinline nounwind optnone
define dso_local void @acquire(i32 noundef %0) #0 !dbg !253 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !254, !DIExpression(), !255)
  %3 = load i32, ptr %2, align 4, !dbg !256
  %4 = getelementptr inbounds [4 x %struct.cna_node_s], ptr @nodes, i32 0, i32 %3, !dbg !257
  %5 = load i32, ptr %2, align 4, !dbg !258
  %6 = icmp ult i32 %5, 2, !dbg !258
  %7 = zext i1 %6 to i32, !dbg !258
  call void @cnalock_acquire(ptr noundef @lock, ptr noundef %4, i32 noundef %7), !dbg !259
  ret void, !dbg !260
}

; Function Attrs: noinline nounwind optnone
define internal void @cnalock_acquire(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 !dbg !261 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !265, !DIExpression(), !266)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !267, !DIExpression(), !268)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !269, !DIExpression(), !270)
  %8 = load ptr, ptr %5, align 4, !dbg !271
  %9 = getelementptr inbounds %struct.cna_node_s, ptr %8, i32 0, i32 0, !dbg !272
  call void @vatomicptr_write_rlx(ptr noundef %9, ptr noundef null), !dbg !273
  %10 = load ptr, ptr %5, align 4, !dbg !274
  %11 = getelementptr inbounds %struct.cna_node_s, ptr %10, i32 0, i32 1, !dbg !275
  call void @vatomicptr_write_rlx(ptr noundef %11, ptr noundef null), !dbg !276
  %12 = load ptr, ptr %5, align 4, !dbg !277
  %13 = getelementptr inbounds %struct.cna_node_s, ptr %12, i32 0, i32 2, !dbg !278
  call void @vatomic32_write_rlx(ptr noundef %13, i32 noundef -1), !dbg !279
    #dbg_declare(ptr %7, !280, !DIExpression(), !281)
  %14 = load ptr, ptr %4, align 4, !dbg !282
  %15 = getelementptr inbounds %struct.cnalock_s, ptr %14, i32 0, i32 0, !dbg !283
  %16 = load ptr, ptr %5, align 4, !dbg !284
  %17 = call ptr @vatomicptr_xchg(ptr noundef %15, ptr noundef %16), !dbg !285
  store ptr %17, ptr %7, align 4, !dbg !281
  %18 = load ptr, ptr %7, align 4, !dbg !286
  %19 = icmp ne ptr %18, null, !dbg !286
  br i1 %19, label %23, label %20, !dbg !288

20:                                               ; preds = %3
  %21 = load ptr, ptr %5, align 4, !dbg !289
  %22 = getelementptr inbounds %struct.cna_node_s, ptr %21, i32 0, i32 0, !dbg !291
  call void @vatomicptr_write_rlx(ptr noundef %22, ptr noundef inttoptr (i32 1 to ptr)), !dbg !292
  br label %33, !dbg !293

23:                                               ; preds = %3
  %24 = load ptr, ptr %5, align 4, !dbg !294
  %25 = getelementptr inbounds %struct.cna_node_s, ptr %24, i32 0, i32 2, !dbg !295
  %26 = load i32, ptr %6, align 4, !dbg !296
  call void @vatomic32_write_rlx(ptr noundef %25, i32 noundef %26), !dbg !297
  %27 = load ptr, ptr %7, align 4, !dbg !298
  %28 = getelementptr inbounds %struct.cna_node_s, ptr %27, i32 0, i32 1, !dbg !299
  %29 = load ptr, ptr %5, align 4, !dbg !300
  call void @vatomicptr_write_rel(ptr noundef %28, ptr noundef %29), !dbg !301
  %30 = load ptr, ptr %5, align 4, !dbg !302
  %31 = getelementptr inbounds %struct.cna_node_s, ptr %30, i32 0, i32 0, !dbg !303
  %32 = call ptr @vatomicptr_await_neq_acq(ptr noundef %31, ptr noundef null), !dbg !304
  br label %33, !dbg !305

33:                                               ; preds = %23, %20
  ret void, !dbg !305
}

; Function Attrs: noinline nounwind optnone
define dso_local void @release(i32 noundef %0) #0 !dbg !306 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !307, !DIExpression(), !308)
  %3 = load i32, ptr %2, align 4, !dbg !309
  %4 = getelementptr inbounds [4 x %struct.cna_node_s], ptr @nodes, i32 0, i32 %3, !dbg !310
  %5 = load i32, ptr %2, align 4, !dbg !311
  %6 = icmp ult i32 %5, 2, !dbg !311
  %7 = zext i1 %6 to i32, !dbg !311
  call void @cnalock_release(ptr noundef @lock, ptr noundef %4, i32 noundef %7), !dbg !312
  ret void, !dbg !313
}

; Function Attrs: noinline nounwind optnone
define internal void @cnalock_release(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 !dbg !314 {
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
    #dbg_declare(ptr %4, !315, !DIExpression(), !316)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !317, !DIExpression(), !318)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !319, !DIExpression(), !320)
    #dbg_declare(ptr %7, !321, !DIExpression(), !322)
  %14 = load ptr, ptr %5, align 4, !dbg !323
  %15 = getelementptr inbounds %struct.cna_node_s, ptr %14, i32 0, i32 1, !dbg !324
  %16 = call ptr @vatomicptr_read_acq(ptr noundef %15), !dbg !325
  store ptr %16, ptr %7, align 4, !dbg !322
    #dbg_declare(ptr %8, !326, !DIExpression(), !327)
  %17 = load ptr, ptr %5, align 4, !dbg !328
  %18 = getelementptr inbounds %struct.cna_node_s, ptr %17, i32 0, i32 0, !dbg !329
  %19 = call ptr @vatomicptr_read_rlx(ptr noundef %18), !dbg !330
  store ptr %19, ptr %8, align 4, !dbg !327
  %20 = load ptr, ptr %7, align 4, !dbg !331
  %21 = icmp ne ptr %20, null, !dbg !331
  br i1 %21, label %57, label %22, !dbg !333

22:                                               ; preds = %3
  %23 = load ptr, ptr %8, align 4, !dbg !334
  %24 = icmp eq ptr %23, inttoptr (i32 1 to ptr), !dbg !337
  br i1 %24, label %25, label %34, !dbg !338

25:                                               ; preds = %22
  %26 = load ptr, ptr %4, align 4, !dbg !339
  %27 = getelementptr inbounds %struct.cnalock_s, ptr %26, i32 0, i32 0, !dbg !342
  %28 = load ptr, ptr %5, align 4, !dbg !343
  %29 = call ptr @vatomicptr_cmpxchg_rel(ptr noundef %27, ptr noundef %28, ptr noundef null), !dbg !344
  %30 = load ptr, ptr %5, align 4, !dbg !345
  %31 = icmp eq ptr %29, %30, !dbg !346
  br i1 %31, label %32, label %33, !dbg !347

32:                                               ; preds = %25
  br label %91, !dbg !348

33:                                               ; preds = %25
  br label %53, !dbg !350

34:                                               ; preds = %22
    #dbg_declare(ptr %9, !351, !DIExpression(), !353)
  %35 = load ptr, ptr %8, align 4, !dbg !354
  store ptr %35, ptr %9, align 4, !dbg !353
    #dbg_declare(ptr %10, !355, !DIExpression(), !356)
  %36 = load ptr, ptr %9, align 4, !dbg !357
  %37 = getelementptr inbounds %struct.cna_node_s, ptr %36, i32 0, i32 1, !dbg !358
  %38 = call ptr @vatomicptr_xchg_rlx(ptr noundef %37, ptr noundef null), !dbg !359
  store ptr %38, ptr %10, align 4, !dbg !356
  %39 = load ptr, ptr %4, align 4, !dbg !360
  %40 = getelementptr inbounds %struct.cnalock_s, ptr %39, i32 0, i32 0, !dbg !362
  %41 = load ptr, ptr %5, align 4, !dbg !363
  %42 = load ptr, ptr %9, align 4, !dbg !364
  %43 = call ptr @vatomicptr_cmpxchg_rel(ptr noundef %40, ptr noundef %41, ptr noundef %42), !dbg !365
  %44 = load ptr, ptr %5, align 4, !dbg !366
  %45 = icmp eq ptr %43, %44, !dbg !367
  br i1 %45, label %46, label %49, !dbg !368

46:                                               ; preds = %34
  %47 = load ptr, ptr %10, align 4, !dbg !369
  %48 = getelementptr inbounds %struct.cna_node_s, ptr %47, i32 0, i32 0, !dbg !371
  call void @vatomicptr_write_rel(ptr noundef %48, ptr noundef inttoptr (i32 1 to ptr)), !dbg !372
  br label %91, !dbg !373

49:                                               ; preds = %34
  %50 = load ptr, ptr %9, align 4, !dbg !374
  %51 = getelementptr inbounds %struct.cna_node_s, ptr %50, i32 0, i32 1, !dbg !375
  %52 = load ptr, ptr %10, align 4, !dbg !376
  call void @vatomicptr_write_rlx(ptr noundef %51, ptr noundef %52), !dbg !377
  br label %53

53:                                               ; preds = %49, %33
  %54 = load ptr, ptr %5, align 4, !dbg !378
  %55 = getelementptr inbounds %struct.cna_node_s, ptr %54, i32 0, i32 1, !dbg !379
  %56 = call ptr @vatomicptr_await_neq_acq(ptr noundef %55, ptr noundef null), !dbg !380
  store ptr %56, ptr %7, align 4, !dbg !381
  br label %57, !dbg !382

57:                                               ; preds = %53, %3
    #dbg_declare(ptr %11, !383, !DIExpression(), !384)
  store ptr null, ptr %11, align 4, !dbg !384
    #dbg_declare(ptr %12, !385, !DIExpression(), !386)
  store ptr inttoptr (i32 1 to ptr), ptr %12, align 4, !dbg !386
    #dbg_declare(ptr %13, !387, !DIExpression(), !388)
  %58 = call i32 @_cnalock_keep_lock_local(), !dbg !389
  store i32 %58, ptr %13, align 4, !dbg !388
  %59 = load i32, ptr %13, align 4, !dbg !390
  %60 = icmp ne i32 %59, 0, !dbg !390
  br i1 %60, label %61, label %68, !dbg !392

61:                                               ; preds = %57
  %62 = load ptr, ptr %5, align 4, !dbg !393
  %63 = load i32, ptr %6, align 4, !dbg !395
  %64 = call ptr @_cnalock_find_successor(ptr noundef %62, i32 noundef %63), !dbg !396
  store ptr %64, ptr %11, align 4, !dbg !397
  %65 = load ptr, ptr %5, align 4, !dbg !398
  %66 = getelementptr inbounds %struct.cna_node_s, ptr %65, i32 0, i32 0, !dbg !399
  %67 = call ptr @vatomicptr_read_rlx(ptr noundef %66), !dbg !400
  store ptr %67, ptr %8, align 4, !dbg !401
  br label %68, !dbg !402

68:                                               ; preds = %61, %57
  %69 = load i32, ptr %13, align 4, !dbg !403
  %70 = icmp ne i32 %69, 0, !dbg !403
  br i1 %70, label %71, label %76, !dbg !405

71:                                               ; preds = %68
  %72 = load ptr, ptr %11, align 4, !dbg !406
  %73 = icmp ne ptr %72, null, !dbg !406
  br i1 %73, label %74, label %76, !dbg !407

74:                                               ; preds = %71
  %75 = load ptr, ptr %8, align 4, !dbg !408
  store ptr %75, ptr %12, align 4, !dbg !410
  br label %87, !dbg !411

76:                                               ; preds = %71, %68
  %77 = load ptr, ptr %8, align 4, !dbg !412
  %78 = icmp ugt ptr %77, inttoptr (i32 1 to ptr), !dbg !414
  br i1 %78, label %79, label %84, !dbg !415

79:                                               ; preds = %76
  %80 = load ptr, ptr %8, align 4, !dbg !416
  %81 = getelementptr inbounds %struct.cna_node_s, ptr %80, i32 0, i32 1, !dbg !418
  %82 = load ptr, ptr %7, align 4, !dbg !419
  %83 = call ptr @vatomicptr_xchg_rlx(ptr noundef %81, ptr noundef %82), !dbg !420
  store ptr %83, ptr %11, align 4, !dbg !421
  br label %86, !dbg !422

84:                                               ; preds = %76
  %85 = load ptr, ptr %7, align 4, !dbg !423
  store ptr %85, ptr %11, align 4, !dbg !425
  br label %86

86:                                               ; preds = %84, %79
  br label %87

87:                                               ; preds = %86, %74
  %88 = load ptr, ptr %11, align 4, !dbg !426
  %89 = getelementptr inbounds %struct.cna_node_s, ptr %88, i32 0, i32 0, !dbg !427
  %90 = load ptr, ptr %12, align 4, !dbg !428
  call void @vatomicptr_write_rel(ptr noundef %89, ptr noundef %90), !dbg !429
  br label %91, !dbg !430

91:                                               ; preds = %87, %46, %32
  ret void, !dbg !430
}

declare void @__VERIFIER_loop_bound(i32 noundef) #3

; Function Attrs: noinline nounwind optnone
define internal void @vatomicptr_write_rlx(ptr noundef %0, ptr noundef %1) #0 !dbg !431 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !435, !DIExpression(), !436)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !437, !DIExpression(), !438)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !439, !srcloc !440
  %6 = load ptr, ptr %3, align 4, !dbg !441
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !442
  %8 = load ptr, ptr %4, align 4, !dbg !443
  store ptr %8, ptr %5, align 4, !dbg !444
  %9 = load i32, ptr %5, align 4, !dbg !444
  store atomic i32 %9, ptr %7 monotonic, align 4, !dbg !444
  call void asm sideeffect "", "~{memory}"() #5, !dbg !445, !srcloc !446
  ret void, !dbg !447
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_xchg(ptr noundef %0, ptr noundef %1) #0 !dbg !448 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !451, !DIExpression(), !452)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !453, !DIExpression(), !454)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !455, !srcloc !456
    #dbg_declare(ptr %5, !457, !DIExpression(), !458)
  %8 = load ptr, ptr %3, align 4, !dbg !459
  %9 = getelementptr inbounds %struct.vatomicptr_s, ptr %8, i32 0, i32 0, !dbg !460
  %10 = load ptr, ptr %4, align 4, !dbg !461
  store ptr %10, ptr %6, align 4, !dbg !462
  %11 = load i32, ptr %6, align 4, !dbg !462
  %12 = atomicrmw xchg ptr %9, i32 %11 seq_cst, align 4, !dbg !462
  store i32 %12, ptr %7, align 4, !dbg !462
  %13 = load ptr, ptr %7, align 4, !dbg !462
  store ptr %13, ptr %5, align 4, !dbg !458
  call void asm sideeffect "", "~{memory}"() #5, !dbg !463, !srcloc !464
  %14 = load ptr, ptr %5, align 4, !dbg !465
  ret ptr %14, !dbg !466
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomicptr_write_rel(ptr noundef %0, ptr noundef %1) #0 !dbg !467 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !468, !DIExpression(), !469)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !470, !DIExpression(), !471)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !472, !srcloc !473
  %6 = load ptr, ptr %3, align 4, !dbg !474
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !475
  %8 = load ptr, ptr %4, align 4, !dbg !476
  store ptr %8, ptr %5, align 4, !dbg !477
  %9 = load i32, ptr %5, align 4, !dbg !477
  store atomic i32 %9, ptr %7 release, align 4, !dbg !477
  call void asm sideeffect "", "~{memory}"() #5, !dbg !478, !srcloc !479
  ret void, !dbg !480
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_await_neq_acq(ptr noundef %0, ptr noundef %1) #0 !dbg !481 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !483, !DIExpression(), !484)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !485, !DIExpression(), !486)
    #dbg_declare(ptr %5, !487, !DIExpression(), !488)
  store ptr null, ptr %5, align 4, !dbg !488
  call void @verification_loop_begin(), !dbg !489
  br label %6, !dbg !489

6:                                                ; preds = %20, %2
  call void @verification_spin_start(), !dbg !491
  %7 = load ptr, ptr %3, align 4, !dbg !491
  %8 = call ptr @vatomicptr_read_acq(ptr noundef %7), !dbg !491
  store ptr %8, ptr %5, align 4, !dbg !491
  %9 = load ptr, ptr %5, align 4, !dbg !491
  %10 = load ptr, ptr %4, align 4, !dbg !491
  %11 = icmp eq ptr %9, %10, !dbg !491
  br i1 %11, label %12, label %13, !dbg !491

12:                                               ; preds = %6
  br label %14, !dbg !491

13:                                               ; preds = %6
  call void @verification_spin_end(i32 noundef 1), !dbg !491
  br label %14, !dbg !491

14:                                               ; preds = %13, %12
  %15 = phi i32 [ 1, %12 ], [ 0, %13 ], !dbg !491
  %16 = icmp ne i32 %15, 0, !dbg !489
  br i1 %16, label %17, label %21, !dbg !489

17:                                               ; preds = %14
  br label %18, !dbg !493

18:                                               ; preds = %17
  br label %19, !dbg !495

19:                                               ; preds = %18
  br label %20, !dbg !497

20:                                               ; preds = %19
  call void @verification_spin_end(i32 noundef 0), !dbg !491
  br label %6, !dbg !491, !llvm.loop !498

21:                                               ; preds = %14
  %22 = load ptr, ptr %5, align 4, !dbg !500
  ret ptr %22, !dbg !501
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_loop_begin() #0 !dbg !502 {
  ret void, !dbg !503
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_start() #0 !dbg !504 {
  ret void, !dbg !505
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_read_acq(ptr noundef %0) #0 !dbg !506 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !509, !DIExpression(), !510)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !511, !srcloc !512
    #dbg_declare(ptr %3, !513, !DIExpression(), !514)
  %5 = load ptr, ptr %2, align 4, !dbg !515
  %6 = getelementptr inbounds %struct.vatomicptr_s, ptr %5, i32 0, i32 0, !dbg !516
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !517
  store i32 %7, ptr %4, align 4, !dbg !517
  %8 = load ptr, ptr %4, align 4, !dbg !517
  store ptr %8, ptr %3, align 4, !dbg !514
  call void asm sideeffect "", "~{memory}"() #5, !dbg !518, !srcloc !519
  %9 = load ptr, ptr %3, align 4, !dbg !520
  ret ptr %9, !dbg !521
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_end(i32 noundef %0) #0 !dbg !522 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !525, !DIExpression(), !526)
  ret void, !dbg !527
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_read_rlx(ptr noundef %0) #0 !dbg !528 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !529, !DIExpression(), !530)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !531, !srcloc !532
    #dbg_declare(ptr %3, !533, !DIExpression(), !534)
  %5 = load ptr, ptr %2, align 4, !dbg !535
  %6 = getelementptr inbounds %struct.vatomicptr_s, ptr %5, i32 0, i32 0, !dbg !536
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !537
  store i32 %7, ptr %4, align 4, !dbg !537
  %8 = load ptr, ptr %4, align 4, !dbg !537
  store ptr %8, ptr %3, align 4, !dbg !534
  call void asm sideeffect "", "~{memory}"() #5, !dbg !538, !srcloc !539
  %9 = load ptr, ptr %3, align 4, !dbg !540
  ret ptr %9, !dbg !541
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_cmpxchg_rel(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !542 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca ptr, align 4
  %8 = alloca ptr, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !545, !DIExpression(), !546)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !547, !DIExpression(), !548)
  store ptr %2, ptr %6, align 4
    #dbg_declare(ptr %6, !549, !DIExpression(), !550)
    #dbg_declare(ptr %7, !551, !DIExpression(), !552)
  %10 = load ptr, ptr %5, align 4, !dbg !553
  store ptr %10, ptr %7, align 4, !dbg !552
  call void asm sideeffect "", "~{memory}"() #5, !dbg !554, !srcloc !555
  %11 = load ptr, ptr %4, align 4, !dbg !556
  %12 = getelementptr inbounds %struct.vatomicptr_s, ptr %11, i32 0, i32 0, !dbg !557
  %13 = load ptr, ptr %6, align 4, !dbg !558
  store ptr %13, ptr %8, align 4, !dbg !559
  %14 = load i32, ptr %7, align 4, !dbg !559
  %15 = load i32, ptr %8, align 4, !dbg !559
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 release monotonic, align 4, !dbg !559
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !559
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !559
  br i1 %18, label %20, label %19, !dbg !559

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !559
  br label %20, !dbg !559

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !559
  store i8 %21, ptr %9, align 1, !dbg !559
  %22 = load i8, ptr %9, align 1, !dbg !559
  %23 = trunc i8 %22 to i1, !dbg !559
  call void asm sideeffect "", "~{memory}"() #5, !dbg !560, !srcloc !561
  %24 = load ptr, ptr %7, align 4, !dbg !562
  ret ptr %24, !dbg !563
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_xchg_rlx(ptr noundef %0, ptr noundef %1) #0 !dbg !564 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !565, !DIExpression(), !566)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !567, !DIExpression(), !568)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !569, !srcloc !570
    #dbg_declare(ptr %5, !571, !DIExpression(), !572)
  %8 = load ptr, ptr %3, align 4, !dbg !573
  %9 = getelementptr inbounds %struct.vatomicptr_s, ptr %8, i32 0, i32 0, !dbg !574
  %10 = load ptr, ptr %4, align 4, !dbg !575
  store ptr %10, ptr %6, align 4, !dbg !576
  %11 = load i32, ptr %6, align 4, !dbg !576
  %12 = atomicrmw xchg ptr %9, i32 %11 monotonic, align 4, !dbg !576
  store i32 %12, ptr %7, align 4, !dbg !576
  %13 = load ptr, ptr %7, align 4, !dbg !576
  store ptr %13, ptr %5, align 4, !dbg !572
  call void asm sideeffect "", "~{memory}"() #5, !dbg !577, !srcloc !578
  %14 = load ptr, ptr %5, align 4, !dbg !579
  ret ptr %14, !dbg !580
}

; Function Attrs: noinline nounwind optnone
define internal i32 @_cnalock_keep_lock_local() #0 !dbg !581 {
  %1 = call i32 @vatomic32_read_rlx(ptr noundef @rand), !dbg !584
  ret i32 %1, !dbg !585
}

; Function Attrs: noinline nounwind optnone
define internal ptr @_cnalock_find_successor(ptr noundef %0, i32 noundef %1) #0 !dbg !586 {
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
    #dbg_declare(ptr %4, !589, !DIExpression(), !590)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !591, !DIExpression(), !592)
    #dbg_declare(ptr %6, !593, !DIExpression(), !594)
  %13 = load ptr, ptr %4, align 4, !dbg !595
  %14 = getelementptr inbounds %struct.cna_node_s, ptr %13, i32 0, i32 1, !dbg !596
  %15 = call ptr @vatomicptr_read_rlx(ptr noundef %14), !dbg !597
  store ptr %15, ptr %6, align 4, !dbg !594
    #dbg_declare(ptr %7, !598, !DIExpression(), !599)
  %16 = load ptr, ptr %4, align 4, !dbg !600
  %17 = getelementptr inbounds %struct.cna_node_s, ptr %16, i32 0, i32 2, !dbg !601
  %18 = call i32 @vatomic32_read_rlx(ptr noundef %17), !dbg !602
  store i32 %18, ptr %7, align 4, !dbg !599
  %19 = load i32, ptr %7, align 4, !dbg !603
  %20 = icmp eq i32 %19, -1, !dbg !605
  br i1 %20, label %21, label %23, !dbg !606

21:                                               ; preds = %2
  %22 = load i32, ptr %5, align 4, !dbg !607
  store i32 %22, ptr %7, align 4, !dbg !609
  br label %23, !dbg !610

23:                                               ; preds = %21, %2
    #dbg_declare(ptr %8, !611, !DIExpression(), !612)
  %24 = load ptr, ptr %6, align 4, !dbg !613
  store ptr %24, ptr %8, align 4, !dbg !612
    #dbg_declare(ptr %9, !614, !DIExpression(), !615)
  %25 = load ptr, ptr %6, align 4, !dbg !616
  store ptr %25, ptr %9, align 4, !dbg !615
    #dbg_declare(ptr %10, !617, !DIExpression(), !618)
  %26 = load ptr, ptr %6, align 4, !dbg !619
  store ptr %26, ptr %10, align 4, !dbg !621
  br label %27, !dbg !622

27:                                               ; preds = %39, %23
  %28 = load ptr, ptr %10, align 4, !dbg !623
  %29 = icmp ne ptr %28, null, !dbg !623
  br i1 %29, label %30, label %36, !dbg !625

30:                                               ; preds = %27
  %31 = load ptr, ptr %10, align 4, !dbg !626
  %32 = getelementptr inbounds %struct.cna_node_s, ptr %31, i32 0, i32 2, !dbg !627
  %33 = call i32 @vatomic32_read_rlx(ptr noundef %32), !dbg !628
  %34 = load i32, ptr %7, align 4, !dbg !629
  %35 = icmp ne i32 %33, %34, !dbg !630
  br label %36

36:                                               ; preds = %30, %27
  %37 = phi i1 [ false, %27 ], [ %35, %30 ], !dbg !631
  br i1 %37, label %38, label %44, !dbg !632

38:                                               ; preds = %36
  br label %39, !dbg !633

39:                                               ; preds = %38
  %40 = load ptr, ptr %10, align 4, !dbg !635
  store ptr %40, ptr %9, align 4, !dbg !636
  %41 = load ptr, ptr %10, align 4, !dbg !637
  %42 = getelementptr inbounds %struct.cna_node_s, ptr %41, i32 0, i32 1, !dbg !638
  %43 = call ptr @vatomicptr_read_acq(ptr noundef %42), !dbg !639
  store ptr %43, ptr %10, align 4, !dbg !640
  br label %27, !dbg !641, !llvm.loop !642

44:                                               ; preds = %36
  %45 = load ptr, ptr %10, align 4, !dbg !644
  %46 = icmp ne ptr %45, null, !dbg !644
  br i1 %46, label %48, label %47, !dbg !646

47:                                               ; preds = %44
  store ptr null, ptr %3, align 4, !dbg !647
  br label %74, !dbg !647

48:                                               ; preds = %44
  %49 = load ptr, ptr %10, align 4, !dbg !649
  %50 = load ptr, ptr %6, align 4, !dbg !651
  %51 = icmp eq ptr %49, %50, !dbg !652
  br i1 %51, label %52, label %54, !dbg !653

52:                                               ; preds = %48
  %53 = load ptr, ptr %6, align 4, !dbg !654
  store ptr %53, ptr %3, align 4, !dbg !656
  br label %74, !dbg !656

54:                                               ; preds = %48
    #dbg_declare(ptr %11, !657, !DIExpression(), !658)
  %55 = load ptr, ptr %4, align 4, !dbg !659
  %56 = getelementptr inbounds %struct.cna_node_s, ptr %55, i32 0, i32 0, !dbg !660
  %57 = call ptr @vatomicptr_read_rlx(ptr noundef %56), !dbg !661
  store ptr %57, ptr %11, align 4, !dbg !658
  %58 = load ptr, ptr %11, align 4, !dbg !662
  %59 = icmp ugt ptr %58, inttoptr (i32 1 to ptr), !dbg !664
  br i1 %59, label %60, label %66, !dbg !665

60:                                               ; preds = %54
    #dbg_declare(ptr %12, !666, !DIExpression(), !668)
  %61 = load ptr, ptr %11, align 4, !dbg !669
  %62 = getelementptr inbounds %struct.cna_node_s, ptr %61, i32 0, i32 1, !dbg !670
  %63 = load ptr, ptr %8, align 4, !dbg !671
  %64 = call ptr @vatomicptr_xchg_rlx(ptr noundef %62, ptr noundef %63), !dbg !672
  store ptr %64, ptr %12, align 4, !dbg !668
  %65 = load ptr, ptr %12, align 4, !dbg !673
  store ptr %65, ptr %8, align 4, !dbg !674
  br label %66, !dbg !675

66:                                               ; preds = %60, %54
  %67 = load ptr, ptr %9, align 4, !dbg !676
  %68 = getelementptr inbounds %struct.cna_node_s, ptr %67, i32 0, i32 1, !dbg !677
  %69 = load ptr, ptr %8, align 4, !dbg !678
  call void @vatomicptr_write_rlx(ptr noundef %68, ptr noundef %69), !dbg !679
  %70 = load ptr, ptr %4, align 4, !dbg !680
  %71 = getelementptr inbounds %struct.cna_node_s, ptr %70, i32 0, i32 0, !dbg !681
  %72 = load ptr, ptr %9, align 4, !dbg !682
  call void @vatomicptr_write_rlx(ptr noundef %71, ptr noundef %72), !dbg !683
  %73 = load ptr, ptr %10, align 4, !dbg !684
  store ptr %73, ptr %3, align 4, !dbg !685
  br label %74, !dbg !685

74:                                               ; preds = %66, %52, %47
  %75 = load ptr, ptr %3, align 4, !dbg !686
  ret ptr %75, !dbg !686
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !687 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !690, !DIExpression(), !691)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !692, !srcloc !693
    #dbg_declare(ptr %3, !694, !DIExpression(), !695)
  %5 = load ptr, ptr %2, align 4, !dbg !696
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !697
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !698
  store i32 %7, ptr %4, align 4, !dbg !698
  %8 = load i32, ptr %4, align 4, !dbg !698
  store i32 %8, ptr %3, align 4, !dbg !695
  call void asm sideeffect "", "~{memory}"() #5, !dbg !699, !srcloc !700
  %9 = load i32, ptr %3, align 4, !dbg !701
  ret i32 %9, !dbg !702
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
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/cnalock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "13221dec963a2d3e2d7dde745a3953ae")
!4 = !{!5, !6, !11, !28}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 37, baseType: !8)
!7 = !DIFile(filename: "libvsync/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "aaa1f2b109e421984c5d277d9f20f032")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !9, line: 85, baseType: !10)
!9 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!10 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 32)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "cna_node_t", file: !13, line: 34, baseType: !14)
!13 = !DIFile(filename: "libvsync/include/vsync/spinlock/cnalock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "5fb6ed5cea3e5324dd7fbfe3086a0764")
!14 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "cna_node_s", file: !13, line: 30, size: 96, elements: !15)
!15 = !{!16, !22, !23}
!16 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !14, file: !13, line: 31, baseType: !17, size: 32, align: 32)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomicptr_t", file: !18, line: 45, baseType: !19)
!18 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!19 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomicptr_s", file: !18, line: 43, size: 32, align: 32, elements: !20)
!20 = !{!21}
!21 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !19, file: !18, line: 44, baseType: !5, size: 32)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !14, file: !13, line: 32, baseType: !17, size: 32, align: 32, offset: 32)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !14, file: !13, line: 33, baseType: !24, size: 32, align: 32, offset: 64)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !18, line: 35, baseType: !25)
!25 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !18, line: 33, size: 32, align: 32, elements: !26)
!26 = !{!27}
!27 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !25, file: !18, line: 34, baseType: !28, size: 32)
!28 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 35, baseType: !29)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !30, line: 26, baseType: !31)
!30 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!31 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !32, line: 42, baseType: !10)
!32 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!33 = !{!0, !34, !41, !46, !50, !55, !62, !67, !69}
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(scope: null, file: !36, line: 100, type: !37, isLocal: true, isDefinition: true)
!36 = !DIFile(filename: "libvsync/include/test/boilerplate/lock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "d689a6987f72148dad99548d545cde0a")
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 136, elements: !39)
!38 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!39 = !{!40}
!40 = !DISubrange(count: 17)
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(scope: null, file: !36, line: 100, type: !43, isLocal: true, isDefinition: true)
!43 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 368, elements: !44)
!44 = !{!45}
!45 = !DISubrange(count: 46)
!46 = !DIGlobalVariableExpression(var: !47, expr: !DIExpression())
!47 = distinct !DIGlobalVariable(scope: null, file: !36, line: 100, type: !48, isLocal: true, isDefinition: true)
!48 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 136, elements: !39)
!49 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !38)
!50 = !DIGlobalVariableExpression(var: !51, expr: !DIExpression())
!51 = distinct !DIGlobalVariable(scope: null, file: !36, line: 101, type: !52, isLocal: true, isDefinition: true)
!52 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 176, elements: !53)
!53 = !{!54}
!54 = !DISubrange(count: 22)
!55 = !DIGlobalVariableExpression(var: !56, expr: !DIExpression())
!56 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !57, line: 17, type: !58, isLocal: false, isDefinition: true)
!57 = !DIFile(filename: "libvsync/test/spinlock/cnalock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "13221dec963a2d3e2d7dde745a3953ae")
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
!68 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !36, line: 88, type: !28, isLocal: true, isDefinition: true)
!69 = !DIGlobalVariableExpression(var: !70, expr: !DIExpression())
!70 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !36, line: 89, type: !28, isLocal: true, isDefinition: true)
!71 = !{i32 7, !"Dwarf Version", i32 5}
!72 = !{i32 2, !"Debug Info Version", i32 3}
!73 = !{i32 1, !"wchar_size", i32 4}
!74 = !{i32 1, !"min_enum_size", i32 4}
!75 = !{i32 8, !"PIC Level", i32 2}
!76 = !{i32 7, !"PIE Level", i32 2}
!77 = !{i32 7, !"frame-pointer", i32 2}
!78 = !{!"Debian clang version 19.1.7 (3+b1)"}
!79 = distinct !DISubprogram(name: "init", scope: !36, file: !36, line: 56, type: !80, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!80 = !DISubroutineType(types: !81)
!81 = !{null}
!82 = !DILocation(line: 58, column: 1, scope: !79)
!83 = distinct !DISubprogram(name: "fini", scope: !36, file: !36, line: 74, type: !80, scopeLine: 75, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!84 = !DILocation(line: 76, column: 1, scope: !83)
!85 = distinct !DISubprogram(name: "cs", scope: !36, file: !36, line: 92, type: !80, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!86 = !DILocation(line: 94, column: 11, scope: !85)
!87 = !DILocation(line: 95, column: 11, scope: !85)
!88 = !DILocation(line: 96, column: 1, scope: !85)
!89 = distinct !DISubprogram(name: "check", scope: !36, file: !36, line: 98, type: !80, scopeLine: 99, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!90 = !DILocation(line: 100, column: 5, scope: !91)
!91 = distinct !DILexicalBlock(scope: !92, file: !36, line: 100, column: 5)
!92 = distinct !DILexicalBlock(scope: !89, file: !36, line: 100, column: 5)
!93 = !DILocation(line: 100, column: 5, scope: !92)
!94 = !DILocation(line: 101, column: 5, scope: !95)
!95 = distinct !DILexicalBlock(scope: !96, file: !36, line: 101, column: 5)
!96 = distinct !DILexicalBlock(scope: !89, file: !36, line: 101, column: 5)
!97 = !DILocation(line: 101, column: 5, scope: !96)
!98 = !DILocation(line: 102, column: 1, scope: !89)
!99 = distinct !DISubprogram(name: "main", scope: !36, file: !36, line: 137, type: !100, scopeLine: 138, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !103)
!100 = !DISubroutineType(types: !101)
!101 = !{!102}
!102 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!103 = !{}
!104 = !DILocalVariable(name: "t", scope: !99, file: !36, line: 139, type: !105)
!105 = !DICompositeType(tag: DW_TAG_array_type, baseType: !106, size: 128, elements: !65)
!106 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !107, line: 27, baseType: !108)
!107 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!108 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!109 = !DILocation(line: 139, column: 15, scope: !99)
!110 = !DILocation(line: 147, column: 5, scope: !99)
!111 = !DILocation(line: 149, column: 5, scope: !99)
!112 = !DILocalVariable(name: "i", scope: !113, file: !36, line: 150, type: !6)
!113 = distinct !DILexicalBlock(scope: !99, file: !36, line: 150, column: 5)
!114 = !DILocation(line: 150, column: 21, scope: !113)
!115 = !DILocation(line: 150, column: 10, scope: !113)
!116 = !DILocation(line: 150, column: 28, scope: !117)
!117 = distinct !DILexicalBlock(scope: !113, file: !36, line: 150, column: 5)
!118 = !DILocation(line: 150, column: 30, scope: !117)
!119 = !DILocation(line: 150, column: 5, scope: !113)
!120 = !DILocation(line: 151, column: 33, scope: !121)
!121 = distinct !DILexicalBlock(scope: !117, file: !36, line: 150, column: 47)
!122 = !DILocation(line: 151, column: 31, scope: !121)
!123 = !DILocation(line: 151, column: 53, scope: !121)
!124 = !DILocation(line: 151, column: 45, scope: !121)
!125 = !DILocation(line: 151, column: 15, scope: !121)
!126 = !DILocation(line: 152, column: 5, scope: !121)
!127 = !DILocation(line: 150, column: 43, scope: !117)
!128 = !DILocation(line: 150, column: 5, scope: !117)
!129 = distinct !{!129, !119, !130, !131}
!130 = !DILocation(line: 152, column: 5, scope: !113)
!131 = !{!"llvm.loop.mustprogress"}
!132 = !DILocation(line: 154, column: 5, scope: !99)
!133 = !DILocation(line: 156, column: 5, scope: !99)
!134 = !DILocalVariable(name: "i", scope: !135, file: !36, line: 157, type: !6)
!135 = distinct !DILexicalBlock(scope: !99, file: !36, line: 157, column: 5)
!136 = !DILocation(line: 157, column: 21, scope: !135)
!137 = !DILocation(line: 157, column: 10, scope: !135)
!138 = !DILocation(line: 157, column: 28, scope: !139)
!139 = distinct !DILexicalBlock(scope: !135, file: !36, line: 157, column: 5)
!140 = !DILocation(line: 157, column: 30, scope: !139)
!141 = !DILocation(line: 157, column: 5, scope: !135)
!142 = !DILocation(line: 158, column: 30, scope: !143)
!143 = distinct !DILexicalBlock(scope: !139, file: !36, line: 157, column: 47)
!144 = !DILocation(line: 158, column: 28, scope: !143)
!145 = !DILocation(line: 158, column: 15, scope: !143)
!146 = !DILocation(line: 159, column: 5, scope: !143)
!147 = !DILocation(line: 157, column: 43, scope: !139)
!148 = !DILocation(line: 157, column: 5, scope: !139)
!149 = distinct !{!149, !141, !150, !131}
!150 = !DILocation(line: 159, column: 5, scope: !135)
!151 = !DILocation(line: 166, column: 5, scope: !99)
!152 = !DILocation(line: 167, column: 5, scope: !99)
!153 = !DILocation(line: 169, column: 5, scope: !99)
!154 = distinct !DISubprogram(name: "verification_loop_bound", scope: !155, file: !155, line: 79, type: !156, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!155 = !DIFile(filename: "libvsync/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "692d84b0ec631f75349f61ab8937035c")
!156 = !DISubroutineType(types: !157)
!157 = !{null, !28}
!158 = !DILocalVariable(name: "bound", arg: 1, scope: !154, file: !155, line: 79, type: !28)
!159 = !DILocation(line: 79, column: 35, scope: !154)
!160 = !DILocation(line: 81, column: 27, scope: !154)
!161 = !DILocation(line: 81, column: 5, scope: !154)
!162 = !DILocation(line: 82, column: 1, scope: !154)
!163 = distinct !DISubprogram(name: "run", scope: !36, file: !36, line: 112, type: !164, scopeLine: 113, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!164 = !DISubroutineType(types: !165)
!165 = !{!5, !5}
!166 = !DILocalVariable(name: "arg", arg: 1, scope: !163, file: !36, line: 112, type: !5)
!167 = !DILocation(line: 112, column: 11, scope: !163)
!168 = !DILocalVariable(name: "tid", scope: !163, file: !36, line: 114, type: !28)
!169 = !DILocation(line: 114, column: 15, scope: !163)
!170 = !DILocation(line: 114, column: 33, scope: !163)
!171 = !DILocation(line: 114, column: 21, scope: !163)
!172 = !DILocation(line: 118, column: 5, scope: !163)
!173 = !DILocalVariable(name: "i", scope: !174, file: !36, line: 119, type: !102)
!174 = distinct !DILexicalBlock(scope: !163, file: !36, line: 119, column: 5)
!175 = !DILocation(line: 119, column: 14, scope: !174)
!176 = !DILocation(line: 119, column: 10, scope: !174)
!177 = !DILocation(line: 119, column: 21, scope: !178)
!178 = distinct !DILexicalBlock(scope: !174, file: !36, line: 119, column: 5)
!179 = !DILocation(line: 119, column: 23, scope: !178)
!180 = !DILocation(line: 119, column: 28, scope: !178)
!181 = !DILocation(line: 119, column: 31, scope: !178)
!182 = !DILocation(line: 0, scope: !178)
!183 = !DILocation(line: 119, column: 5, scope: !174)
!184 = !DILocation(line: 123, column: 9, scope: !185)
!185 = distinct !DILexicalBlock(scope: !178, file: !36, line: 119, column: 63)
!186 = !DILocalVariable(name: "j", scope: !187, file: !36, line: 124, type: !102)
!187 = distinct !DILexicalBlock(scope: !185, file: !36, line: 124, column: 9)
!188 = !DILocation(line: 124, column: 18, scope: !187)
!189 = !DILocation(line: 124, column: 14, scope: !187)
!190 = !DILocation(line: 124, column: 25, scope: !191)
!191 = distinct !DILexicalBlock(scope: !187, file: !36, line: 124, column: 9)
!192 = !DILocation(line: 124, column: 27, scope: !191)
!193 = !DILocation(line: 124, column: 32, scope: !191)
!194 = !DILocation(line: 124, column: 35, scope: !191)
!195 = !DILocation(line: 0, scope: !191)
!196 = !DILocation(line: 124, column: 9, scope: !187)
!197 = !DILocation(line: 125, column: 21, scope: !198)
!198 = distinct !DILexicalBlock(scope: !191, file: !36, line: 124, column: 67)
!199 = !DILocation(line: 125, column: 13, scope: !198)
!200 = !DILocation(line: 126, column: 13, scope: !198)
!201 = !DILocation(line: 127, column: 9, scope: !198)
!202 = !DILocation(line: 124, column: 63, scope: !191)
!203 = !DILocation(line: 124, column: 9, scope: !191)
!204 = distinct !{!204, !196, !205, !131}
!205 = !DILocation(line: 127, column: 9, scope: !187)
!206 = !DILocation(line: 128, column: 9, scope: !185)
!207 = !DILocalVariable(name: "j", scope: !208, file: !36, line: 129, type: !102)
!208 = distinct !DILexicalBlock(scope: !185, file: !36, line: 129, column: 9)
!209 = !DILocation(line: 129, column: 18, scope: !208)
!210 = !DILocation(line: 129, column: 14, scope: !208)
!211 = !DILocation(line: 129, column: 25, scope: !212)
!212 = distinct !DILexicalBlock(scope: !208, file: !36, line: 129, column: 9)
!213 = !DILocation(line: 129, column: 27, scope: !212)
!214 = !DILocation(line: 129, column: 32, scope: !212)
!215 = !DILocation(line: 129, column: 35, scope: !212)
!216 = !DILocation(line: 0, scope: !212)
!217 = !DILocation(line: 129, column: 9, scope: !208)
!218 = !DILocation(line: 130, column: 21, scope: !219)
!219 = distinct !DILexicalBlock(scope: !212, file: !36, line: 129, column: 67)
!220 = !DILocation(line: 130, column: 13, scope: !219)
!221 = !DILocation(line: 131, column: 9, scope: !219)
!222 = !DILocation(line: 129, column: 63, scope: !212)
!223 = !DILocation(line: 129, column: 9, scope: !212)
!224 = distinct !{!224, !217, !225, !131}
!225 = !DILocation(line: 131, column: 9, scope: !208)
!226 = !DILocation(line: 132, column: 5, scope: !185)
!227 = !DILocation(line: 119, column: 59, scope: !178)
!228 = !DILocation(line: 119, column: 5, scope: !178)
!229 = distinct !{!229, !183, !230, !131}
!230 = !DILocation(line: 132, column: 5, scope: !174)
!231 = !DILocation(line: 133, column: 5, scope: !163)
!232 = distinct !DISubprogram(name: "post", scope: !57, file: !57, line: 21, type: !80, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!233 = !DILocation(line: 24, column: 5, scope: !232)
!234 = !DILocation(line: 26, column: 1, scope: !232)
!235 = distinct !DISubprogram(name: "vatomic32_write_rlx", scope: !236, file: !236, line: 459, type: !237, scopeLine: 460, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!236 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "e869ed6c255b7830945962ef2e0d4533")
!237 = !DISubroutineType(types: !238)
!238 = !{null, !239, !28}
!239 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 32)
!240 = !DILocalVariable(name: "a", arg: 1, scope: !235, file: !236, line: 459, type: !239)
!241 = !DILocation(line: 459, column: 34, scope: !235)
!242 = !DILocalVariable(name: "v", arg: 2, scope: !235, file: !236, line: 459, type: !28)
!243 = !DILocation(line: 459, column: 47, scope: !235)
!244 = !DILocation(line: 461, column: 5, scope: !235)
!245 = !{i64 2147945733}
!246 = !DILocation(line: 462, column: 23, scope: !235)
!247 = !DILocation(line: 462, column: 26, scope: !235)
!248 = !DILocation(line: 462, column: 30, scope: !235)
!249 = !DILocation(line: 462, column: 5, scope: !235)
!250 = !DILocation(line: 463, column: 5, scope: !235)
!251 = !{i64 2147945779}
!252 = !DILocation(line: 464, column: 1, scope: !235)
!253 = distinct !DISubprogram(name: "acquire", scope: !57, file: !57, line: 31, type: !156, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !103)
!254 = !DILocalVariable(name: "tid", arg: 1, scope: !253, file: !57, line: 31, type: !28)
!255 = !DILocation(line: 31, column: 19, scope: !253)
!256 = !DILocation(line: 33, column: 35, scope: !253)
!257 = !DILocation(line: 33, column: 29, scope: !253)
!258 = !DILocation(line: 33, column: 41, scope: !253)
!259 = !DILocation(line: 33, column: 5, scope: !253)
!260 = !DILocation(line: 34, column: 1, scope: !253)
!261 = distinct !DISubprogram(name: "cnalock_acquire", scope: !13, file: !13, line: 73, type: !262, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!262 = !DISubroutineType(types: !263)
!263 = !{null, !264, !11, !28}
!264 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !58, size: 32)
!265 = !DILocalVariable(name: "lock", arg: 1, scope: !261, file: !13, line: 73, type: !264)
!266 = !DILocation(line: 73, column: 28, scope: !261)
!267 = !DILocalVariable(name: "me", arg: 2, scope: !261, file: !13, line: 73, type: !11)
!268 = !DILocation(line: 73, column: 46, scope: !261)
!269 = !DILocalVariable(name: "numa_node", arg: 3, scope: !261, file: !13, line: 73, type: !28)
!270 = !DILocation(line: 73, column: 60, scope: !261)
!271 = !DILocation(line: 75, column: 27, scope: !261)
!272 = !DILocation(line: 75, column: 31, scope: !261)
!273 = !DILocation(line: 75, column: 5, scope: !261)
!274 = !DILocation(line: 76, column: 27, scope: !261)
!275 = !DILocation(line: 76, column: 31, scope: !261)
!276 = !DILocation(line: 76, column: 5, scope: !261)
!277 = !DILocation(line: 77, column: 26, scope: !261)
!278 = !DILocation(line: 77, column: 30, scope: !261)
!279 = !DILocation(line: 77, column: 5, scope: !261)
!280 = !DILocalVariable(name: "tail", scope: !261, file: !13, line: 80, type: !11)
!281 = !DILocation(line: 80, column: 17, scope: !261)
!282 = !DILocation(line: 80, column: 41, scope: !261)
!283 = !DILocation(line: 80, column: 47, scope: !261)
!284 = !DILocation(line: 80, column: 53, scope: !261)
!285 = !DILocation(line: 80, column: 24, scope: !261)
!286 = !DILocation(line: 82, column: 10, scope: !287)
!287 = distinct !DILexicalBlock(scope: !261, file: !13, line: 82, column: 9)
!288 = !DILocation(line: 82, column: 9, scope: !261)
!289 = !DILocation(line: 83, column: 31, scope: !290)
!290 = distinct !DILexicalBlock(scope: !287, file: !13, line: 82, column: 16)
!291 = !DILocation(line: 83, column: 35, scope: !290)
!292 = !DILocation(line: 83, column: 9, scope: !290)
!293 = !DILocation(line: 84, column: 9, scope: !290)
!294 = !DILocation(line: 87, column: 26, scope: !261)
!295 = !DILocation(line: 87, column: 30, scope: !261)
!296 = !DILocation(line: 87, column: 36, scope: !261)
!297 = !DILocation(line: 87, column: 5, scope: !261)
!298 = !DILocation(line: 90, column: 27, scope: !261)
!299 = !DILocation(line: 90, column: 33, scope: !261)
!300 = !DILocation(line: 90, column: 39, scope: !261)
!301 = !DILocation(line: 90, column: 5, scope: !261)
!302 = !DILocation(line: 92, column: 31, scope: !261)
!303 = !DILocation(line: 92, column: 35, scope: !261)
!304 = !DILocation(line: 92, column: 5, scope: !261)
!305 = !DILocation(line: 93, column: 1, scope: !261)
!306 = distinct !DISubprogram(name: "release", scope: !57, file: !57, line: 37, type: !156, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !103)
!307 = !DILocalVariable(name: "tid", arg: 1, scope: !306, file: !57, line: 37, type: !28)
!308 = !DILocation(line: 37, column: 19, scope: !306)
!309 = !DILocation(line: 39, column: 35, scope: !306)
!310 = !DILocation(line: 39, column: 29, scope: !306)
!311 = !DILocation(line: 39, column: 41, scope: !306)
!312 = !DILocation(line: 39, column: 5, scope: !306)
!313 = !DILocation(line: 40, column: 1, scope: !306)
!314 = distinct !DISubprogram(name: "cnalock_release", scope: !13, file: !13, line: 170, type: !262, scopeLine: 171, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!315 = !DILocalVariable(name: "lock", arg: 1, scope: !314, file: !13, line: 170, type: !264)
!316 = !DILocation(line: 170, column: 28, scope: !314)
!317 = !DILocalVariable(name: "me", arg: 2, scope: !314, file: !13, line: 170, type: !11)
!318 = !DILocation(line: 170, column: 46, scope: !314)
!319 = !DILocalVariable(name: "numa_node", arg: 3, scope: !314, file: !13, line: 170, type: !28)
!320 = !DILocation(line: 170, column: 60, scope: !314)
!321 = !DILocalVariable(name: "next", scope: !314, file: !13, line: 172, type: !11)
!322 = !DILocation(line: 172, column: 17, scope: !314)
!323 = !DILocation(line: 172, column: 45, scope: !314)
!324 = !DILocation(line: 172, column: 49, scope: !314)
!325 = !DILocation(line: 172, column: 24, scope: !314)
!326 = !DILocalVariable(name: "spin", scope: !314, file: !13, line: 173, type: !11)
!327 = !DILocation(line: 173, column: 17, scope: !314)
!328 = !DILocation(line: 173, column: 45, scope: !314)
!329 = !DILocation(line: 173, column: 49, scope: !314)
!330 = !DILocation(line: 173, column: 24, scope: !314)
!331 = !DILocation(line: 175, column: 10, scope: !332)
!332 = distinct !DILexicalBlock(scope: !314, file: !13, line: 175, column: 9)
!333 = !DILocation(line: 175, column: 9, scope: !314)
!334 = !DILocation(line: 177, column: 13, scope: !335)
!335 = distinct !DILexicalBlock(scope: !336, file: !13, line: 177, column: 13)
!336 = distinct !DILexicalBlock(scope: !332, file: !13, line: 175, column: 16)
!337 = !DILocation(line: 177, column: 18, scope: !335)
!338 = !DILocation(line: 177, column: 13, scope: !336)
!339 = !DILocation(line: 180, column: 41, scope: !340)
!340 = distinct !DILexicalBlock(scope: !341, file: !13, line: 180, column: 17)
!341 = distinct !DILexicalBlock(scope: !335, file: !13, line: 177, column: 32)
!342 = !DILocation(line: 180, column: 47, scope: !340)
!343 = !DILocation(line: 180, column: 53, scope: !340)
!344 = !DILocation(line: 180, column: 17, scope: !340)
!345 = !DILocation(line: 180, column: 66, scope: !340)
!346 = !DILocation(line: 180, column: 63, scope: !340)
!347 = !DILocation(line: 180, column: 17, scope: !341)
!348 = !DILocation(line: 181, column: 17, scope: !349)
!349 = distinct !DILexicalBlock(scope: !340, file: !13, line: 180, column: 70)
!350 = !DILocation(line: 183, column: 9, scope: !341)
!351 = !DILocalVariable(name: "sec_tail", scope: !352, file: !13, line: 184, type: !11)
!352 = distinct !DILexicalBlock(scope: !335, file: !13, line: 183, column: 16)
!353 = !DILocation(line: 184, column: 25, scope: !352)
!354 = !DILocation(line: 184, column: 36, scope: !352)
!355 = !DILocalVariable(name: "sec_head", scope: !352, file: !13, line: 186, type: !11)
!356 = !DILocation(line: 186, column: 25, scope: !352)
!357 = !DILocation(line: 186, column: 57, scope: !352)
!358 = !DILocation(line: 186, column: 67, scope: !352)
!359 = !DILocation(line: 186, column: 36, scope: !352)
!360 = !DILocation(line: 189, column: 41, scope: !361)
!361 = distinct !DILexicalBlock(scope: !352, file: !13, line: 189, column: 17)
!362 = !DILocation(line: 189, column: 47, scope: !361)
!363 = !DILocation(line: 189, column: 53, scope: !361)
!364 = !DILocation(line: 189, column: 57, scope: !361)
!365 = !DILocation(line: 189, column: 17, scope: !361)
!366 = !DILocation(line: 189, column: 70, scope: !361)
!367 = !DILocation(line: 189, column: 67, scope: !361)
!368 = !DILocation(line: 189, column: 17, scope: !352)
!369 = !DILocation(line: 191, column: 39, scope: !370)
!370 = distinct !DILexicalBlock(scope: !361, file: !13, line: 189, column: 74)
!371 = !DILocation(line: 191, column: 49, scope: !370)
!372 = !DILocation(line: 191, column: 17, scope: !370)
!373 = !DILocation(line: 192, column: 17, scope: !370)
!374 = !DILocation(line: 195, column: 35, scope: !352)
!375 = !DILocation(line: 195, column: 45, scope: !352)
!376 = !DILocation(line: 195, column: 51, scope: !352)
!377 = !DILocation(line: 195, column: 13, scope: !352)
!378 = !DILocation(line: 197, column: 42, scope: !336)
!379 = !DILocation(line: 197, column: 46, scope: !336)
!380 = !DILocation(line: 197, column: 16, scope: !336)
!381 = !DILocation(line: 197, column: 14, scope: !336)
!382 = !DILocation(line: 198, column: 5, scope: !336)
!383 = !DILocalVariable(name: "succ", scope: !314, file: !13, line: 199, type: !11)
!384 = !DILocation(line: 199, column: 17, scope: !314)
!385 = !DILocalVariable(name: "value", scope: !314, file: !13, line: 200, type: !5)
!386 = !DILocation(line: 200, column: 11, scope: !314)
!387 = !DILocalVariable(name: "keep_lock", scope: !314, file: !13, line: 202, type: !28)
!388 = !DILocation(line: 202, column: 15, scope: !314)
!389 = !DILocation(line: 202, column: 27, scope: !314)
!390 = !DILocation(line: 204, column: 9, scope: !391)
!391 = distinct !DILexicalBlock(scope: !314, file: !13, line: 204, column: 9)
!392 = !DILocation(line: 204, column: 9, scope: !314)
!393 = !DILocation(line: 205, column: 40, scope: !394)
!394 = distinct !DILexicalBlock(scope: !391, file: !13, line: 204, column: 20)
!395 = !DILocation(line: 205, column: 44, scope: !394)
!396 = !DILocation(line: 205, column: 16, scope: !394)
!397 = !DILocation(line: 205, column: 14, scope: !394)
!398 = !DILocation(line: 206, column: 37, scope: !394)
!399 = !DILocation(line: 206, column: 41, scope: !394)
!400 = !DILocation(line: 206, column: 16, scope: !394)
!401 = !DILocation(line: 206, column: 14, scope: !394)
!402 = !DILocation(line: 208, column: 5, scope: !394)
!403 = !DILocation(line: 210, column: 9, scope: !404)
!404 = distinct !DILexicalBlock(scope: !314, file: !13, line: 210, column: 9)
!405 = !DILocation(line: 210, column: 19, scope: !404)
!406 = !DILocation(line: 210, column: 22, scope: !404)
!407 = !DILocation(line: 210, column: 9, scope: !314)
!408 = !DILocation(line: 211, column: 17, scope: !409)
!409 = distinct !DILexicalBlock(scope: !404, file: !13, line: 210, column: 28)
!410 = !DILocation(line: 211, column: 15, scope: !409)
!411 = !DILocation(line: 212, column: 5, scope: !409)
!412 = !DILocation(line: 212, column: 16, scope: !413)
!413 = distinct !DILexicalBlock(scope: !404, file: !13, line: 212, column: 16)
!414 = !DILocation(line: 212, column: 21, scope: !413)
!415 = !DILocation(line: 212, column: 16, scope: !404)
!416 = !DILocation(line: 216, column: 37, scope: !417)
!417 = distinct !DILexicalBlock(scope: !413, file: !13, line: 212, column: 40)
!418 = !DILocation(line: 216, column: 43, scope: !417)
!419 = !DILocation(line: 216, column: 49, scope: !417)
!420 = !DILocation(line: 216, column: 16, scope: !417)
!421 = !DILocation(line: 216, column: 14, scope: !417)
!422 = !DILocation(line: 217, column: 5, scope: !417)
!423 = !DILocation(line: 218, column: 16, scope: !424)
!424 = distinct !DILexicalBlock(scope: !413, file: !13, line: 217, column: 12)
!425 = !DILocation(line: 218, column: 14, scope: !424)
!426 = !DILocation(line: 221, column: 27, scope: !314)
!427 = !DILocation(line: 221, column: 33, scope: !314)
!428 = !DILocation(line: 221, column: 39, scope: !314)
!429 = !DILocation(line: 221, column: 5, scope: !314)
!430 = !DILocation(line: 222, column: 1, scope: !314)
!431 = distinct !DISubprogram(name: "vatomicptr_write_rlx", scope: !236, file: !236, line: 576, type: !432, scopeLine: 577, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!432 = !DISubroutineType(types: !433)
!433 = !{null, !434, !5}
!434 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 32)
!435 = !DILocalVariable(name: "a", arg: 1, scope: !431, file: !236, line: 576, type: !434)
!436 = !DILocation(line: 576, column: 36, scope: !431)
!437 = !DILocalVariable(name: "v", arg: 2, scope: !431, file: !236, line: 576, type: !5)
!438 = !DILocation(line: 576, column: 45, scope: !431)
!439 = !DILocation(line: 578, column: 5, scope: !431)
!440 = !{i64 2147946489}
!441 = !DILocation(line: 579, column: 23, scope: !431)
!442 = !DILocation(line: 579, column: 26, scope: !431)
!443 = !DILocation(line: 579, column: 30, scope: !431)
!444 = !DILocation(line: 579, column: 5, scope: !431)
!445 = !DILocation(line: 580, column: 5, scope: !431)
!446 = !{i64 2147946535}
!447 = !DILocation(line: 581, column: 1, scope: !431)
!448 = distinct !DISubprogram(name: "vatomicptr_xchg", scope: !236, file: !236, line: 893, type: !449, scopeLine: 894, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!449 = !DISubroutineType(types: !450)
!450 = !{!5, !434, !5}
!451 = !DILocalVariable(name: "a", arg: 1, scope: !448, file: !236, line: 893, type: !434)
!452 = !DILocation(line: 893, column: 31, scope: !448)
!453 = !DILocalVariable(name: "v", arg: 2, scope: !448, file: !236, line: 893, type: !5)
!454 = !DILocation(line: 893, column: 40, scope: !448)
!455 = !DILocation(line: 895, column: 5, scope: !448)
!456 = !{i64 2147948253}
!457 = !DILocalVariable(name: "tmp", scope: !448, file: !236, line: 896, type: !5)
!458 = !DILocation(line: 896, column: 11, scope: !448)
!459 = !DILocation(line: 897, column: 10, scope: !448)
!460 = !DILocation(line: 897, column: 13, scope: !448)
!461 = !DILocation(line: 897, column: 25, scope: !448)
!462 = !DILocation(line: 896, column: 25, scope: !448)
!463 = !DILocation(line: 898, column: 5, scope: !448)
!464 = !{i64 2147948299}
!465 = !DILocation(line: 899, column: 12, scope: !448)
!466 = !DILocation(line: 899, column: 5, scope: !448)
!467 = distinct !DISubprogram(name: "vatomicptr_write_rel", scope: !236, file: !236, line: 563, type: !432, scopeLine: 564, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!468 = !DILocalVariable(name: "a", arg: 1, scope: !467, file: !236, line: 563, type: !434)
!469 = !DILocation(line: 563, column: 36, scope: !467)
!470 = !DILocalVariable(name: "v", arg: 2, scope: !467, file: !236, line: 563, type: !5)
!471 = !DILocation(line: 563, column: 45, scope: !467)
!472 = !DILocation(line: 565, column: 5, scope: !467)
!473 = !{i64 2147946405}
!474 = !DILocation(line: 566, column: 23, scope: !467)
!475 = !DILocation(line: 566, column: 26, scope: !467)
!476 = !DILocation(line: 566, column: 30, scope: !467)
!477 = !DILocation(line: 566, column: 5, scope: !467)
!478 = !DILocation(line: 567, column: 5, scope: !467)
!479 = !{i64 2147946451}
!480 = !DILocation(line: 568, column: 1, scope: !467)
!481 = distinct !DISubprogram(name: "vatomicptr_await_neq_acq", scope: !482, file: !482, line: 4343, type: !449, scopeLine: 4344, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!482 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "c23435a61c20c52067ad3a797590fbbd")
!483 = !DILocalVariable(name: "a", arg: 1, scope: !481, file: !482, line: 4343, type: !434)
!484 = !DILocation(line: 4343, column: 40, scope: !481)
!485 = !DILocalVariable(name: "c", arg: 2, scope: !481, file: !482, line: 4343, type: !5)
!486 = !DILocation(line: 4343, column: 49, scope: !481)
!487 = !DILocalVariable(name: "cur", scope: !481, file: !482, line: 4345, type: !5)
!488 = !DILocation(line: 4345, column: 11, scope: !481)
!489 = !DILocation(line: 4346, column: 5, scope: !490)
!490 = distinct !DILexicalBlock(scope: !481, file: !482, line: 4346, column: 5)
!491 = !DILocation(line: 4346, column: 5, scope: !492)
!492 = distinct !DILexicalBlock(scope: !490, file: !482, line: 4346, column: 5)
!493 = !DILocation(line: 4347, column: 9, scope: !494)
!494 = distinct !DILexicalBlock(scope: !492, file: !482, line: 4346, column: 60)
!495 = !DILocation(line: 4347, column: 9, scope: !496)
!496 = distinct !DILexicalBlock(scope: !494, file: !482, line: 4347, column: 9)
!497 = !DILocation(line: 4348, column: 5, scope: !494)
!498 = distinct !{!498, !489, !499, !131}
!499 = !DILocation(line: 4348, column: 5, scope: !490)
!500 = !DILocation(line: 4349, column: 12, scope: !481)
!501 = !DILocation(line: 4349, column: 5, scope: !481)
!502 = distinct !DISubprogram(name: "verification_loop_begin", scope: !155, file: !155, line: 28, type: !80, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!503 = !DILocation(line: 31, column: 1, scope: !502)
!504 = distinct !DISubprogram(name: "verification_spin_start", scope: !155, file: !155, line: 33, type: !80, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!505 = !DILocation(line: 36, column: 1, scope: !504)
!506 = distinct !DISubprogram(name: "vatomicptr_read_acq", scope: !236, file: !236, line: 321, type: !507, scopeLine: 322, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!507 = !DISubroutineType(types: !508)
!508 = !{!5, !434}
!509 = !DILocalVariable(name: "a", arg: 1, scope: !506, file: !236, line: 321, type: !434)
!510 = !DILocation(line: 321, column: 35, scope: !506)
!511 = !DILocation(line: 323, column: 5, scope: !506)
!512 = !{i64 2147944893}
!513 = !DILocalVariable(name: "tmp", scope: !506, file: !236, line: 324, type: !5)
!514 = !DILocation(line: 324, column: 11, scope: !506)
!515 = !DILocation(line: 325, column: 10, scope: !506)
!516 = !DILocation(line: 325, column: 13, scope: !506)
!517 = !DILocation(line: 324, column: 25, scope: !506)
!518 = !DILocation(line: 326, column: 5, scope: !506)
!519 = !{i64 2147944939}
!520 = !DILocation(line: 327, column: 12, scope: !506)
!521 = !DILocation(line: 327, column: 5, scope: !506)
!522 = distinct !DISubprogram(name: "verification_spin_end", scope: !155, file: !155, line: 38, type: !523, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!523 = !DISubroutineType(types: !524)
!524 = !{null, !102}
!525 = !DILocalVariable(name: "v", arg: 1, scope: !522, file: !155, line: 38, type: !102)
!526 = !DILocation(line: 38, column: 27, scope: !522)
!527 = !DILocation(line: 41, column: 1, scope: !522)
!528 = distinct !DISubprogram(name: "vatomicptr_read_rlx", scope: !236, file: !236, line: 336, type: !507, scopeLine: 337, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!529 = !DILocalVariable(name: "a", arg: 1, scope: !528, file: !236, line: 336, type: !434)
!530 = !DILocation(line: 336, column: 35, scope: !528)
!531 = !DILocation(line: 338, column: 5, scope: !528)
!532 = !{i64 2147944977}
!533 = !DILocalVariable(name: "tmp", scope: !528, file: !236, line: 339, type: !5)
!534 = !DILocation(line: 339, column: 11, scope: !528)
!535 = !DILocation(line: 340, column: 10, scope: !528)
!536 = !DILocation(line: 340, column: 13, scope: !528)
!537 = !DILocation(line: 339, column: 25, scope: !528)
!538 = !DILocation(line: 341, column: 5, scope: !528)
!539 = !{i64 2147945023}
!540 = !DILocation(line: 342, column: 12, scope: !528)
!541 = !DILocation(line: 342, column: 5, scope: !528)
!542 = distinct !DISubprogram(name: "vatomicptr_cmpxchg_rel", scope: !236, file: !236, line: 1331, type: !543, scopeLine: 1332, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!543 = !DISubroutineType(types: !544)
!544 = !{!5, !434, !5, !5}
!545 = !DILocalVariable(name: "a", arg: 1, scope: !542, file: !236, line: 1331, type: !434)
!546 = !DILocation(line: 1331, column: 38, scope: !542)
!547 = !DILocalVariable(name: "e", arg: 2, scope: !542, file: !236, line: 1331, type: !5)
!548 = !DILocation(line: 1331, column: 47, scope: !542)
!549 = !DILocalVariable(name: "v", arg: 3, scope: !542, file: !236, line: 1331, type: !5)
!550 = !DILocation(line: 1331, column: 56, scope: !542)
!551 = !DILocalVariable(name: "exp", scope: !542, file: !236, line: 1333, type: !5)
!552 = !DILocation(line: 1333, column: 11, scope: !542)
!553 = !DILocation(line: 1333, column: 25, scope: !542)
!554 = !DILocation(line: 1334, column: 5, scope: !542)
!555 = !{i64 2147950613}
!556 = !DILocation(line: 1335, column: 34, scope: !542)
!557 = !DILocation(line: 1335, column: 37, scope: !542)
!558 = !DILocation(line: 1335, column: 55, scope: !542)
!559 = !DILocation(line: 1335, column: 5, scope: !542)
!560 = !DILocation(line: 1338, column: 5, scope: !542)
!561 = !{i64 2147950667}
!562 = !DILocation(line: 1339, column: 12, scope: !542)
!563 = !DILocation(line: 1339, column: 5, scope: !542)
!564 = distinct !DISubprogram(name: "vatomicptr_xchg_rlx", scope: !236, file: !236, line: 938, type: !449, scopeLine: 939, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!565 = !DILocalVariable(name: "a", arg: 1, scope: !564, file: !236, line: 938, type: !434)
!566 = !DILocation(line: 938, column: 35, scope: !564)
!567 = !DILocalVariable(name: "v", arg: 2, scope: !564, file: !236, line: 938, type: !5)
!568 = !DILocation(line: 938, column: 44, scope: !564)
!569 = !DILocation(line: 940, column: 5, scope: !564)
!570 = !{i64 2147948505}
!571 = !DILocalVariable(name: "tmp", scope: !564, file: !236, line: 941, type: !5)
!572 = !DILocation(line: 941, column: 11, scope: !564)
!573 = !DILocation(line: 942, column: 10, scope: !564)
!574 = !DILocation(line: 942, column: 13, scope: !564)
!575 = !DILocation(line: 942, column: 25, scope: !564)
!576 = !DILocation(line: 941, column: 25, scope: !564)
!577 = !DILocation(line: 943, column: 5, scope: !564)
!578 = !{i64 2147948551}
!579 = !DILocation(line: 944, column: 12, scope: !564)
!580 = !DILocation(line: 944, column: 5, scope: !564)
!581 = distinct !DISubprogram(name: "_cnalock_keep_lock_local", scope: !13, file: !13, line: 101, type: !582, scopeLine: 102, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!582 = !DISubroutineType(types: !583)
!583 = !{!28}
!584 = !DILocation(line: 104, column: 12, scope: !581)
!585 = !DILocation(line: 104, column: 5, scope: !581)
!586 = distinct !DISubprogram(name: "_cnalock_find_successor", scope: !13, file: !13, line: 118, type: !587, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!587 = !DISubroutineType(types: !588)
!588 = !{!11, !11, !28}
!589 = !DILocalVariable(name: "me", arg: 1, scope: !586, file: !13, line: 118, type: !11)
!590 = !DILocation(line: 118, column: 37, scope: !586)
!591 = !DILocalVariable(name: "numa_node", arg: 2, scope: !586, file: !13, line: 118, type: !28)
!592 = !DILocation(line: 118, column: 51, scope: !586)
!593 = !DILocalVariable(name: "next", scope: !586, file: !13, line: 120, type: !11)
!594 = !DILocation(line: 120, column: 17, scope: !586)
!595 = !DILocation(line: 120, column: 46, scope: !586)
!596 = !DILocation(line: 120, column: 50, scope: !586)
!597 = !DILocation(line: 120, column: 25, scope: !586)
!598 = !DILocalVariable(name: "my_node", scope: !586, file: !13, line: 121, type: !28)
!599 = !DILocation(line: 121, column: 15, scope: !586)
!600 = !DILocation(line: 121, column: 45, scope: !586)
!601 = !DILocation(line: 121, column: 49, scope: !586)
!602 = !DILocation(line: 121, column: 25, scope: !586)
!603 = !DILocation(line: 123, column: 9, scope: !604)
!604 = distinct !DILexicalBlock(scope: !586, file: !13, line: 123, column: 9)
!605 = !DILocation(line: 123, column: 17, scope: !604)
!606 = !DILocation(line: 123, column: 9, scope: !586)
!607 = !DILocation(line: 124, column: 19, scope: !608)
!608 = distinct !DILexicalBlock(scope: !604, file: !13, line: 123, column: 40)
!609 = !DILocation(line: 124, column: 17, scope: !608)
!610 = !DILocation(line: 125, column: 5, scope: !608)
!611 = !DILocalVariable(name: "sec_head", scope: !586, file: !13, line: 127, type: !11)
!612 = !DILocation(line: 127, column: 17, scope: !586)
!613 = !DILocation(line: 127, column: 28, scope: !586)
!614 = !DILocalVariable(name: "sec_tail", scope: !586, file: !13, line: 128, type: !11)
!615 = !DILocation(line: 128, column: 17, scope: !586)
!616 = !DILocation(line: 128, column: 28, scope: !586)
!617 = !DILocalVariable(name: "cur", scope: !586, file: !13, line: 130, type: !11)
!618 = !DILocation(line: 130, column: 17, scope: !586)
!619 = !DILocation(line: 133, column: 21, scope: !620)
!620 = distinct !DILexicalBlock(scope: !586, file: !13, line: 133, column: 5)
!621 = !DILocation(line: 133, column: 19, scope: !620)
!622 = !DILocation(line: 133, column: 10, scope: !620)
!623 = !DILocation(line: 133, column: 27, scope: !624)
!624 = distinct !DILexicalBlock(scope: !620, file: !13, line: 133, column: 5)
!625 = !DILocation(line: 133, column: 31, scope: !624)
!626 = !DILocation(line: 133, column: 54, scope: !624)
!627 = !DILocation(line: 133, column: 59, scope: !624)
!628 = !DILocation(line: 133, column: 34, scope: !624)
!629 = !DILocation(line: 133, column: 68, scope: !624)
!630 = !DILocation(line: 133, column: 65, scope: !624)
!631 = !DILocation(line: 0, scope: !624)
!632 = !DILocation(line: 133, column: 5, scope: !620)
!633 = !DILocation(line: 134, column: 66, scope: !634)
!634 = distinct !DILexicalBlock(scope: !624, file: !13, line: 134, column: 65)
!635 = !DILocation(line: 134, column: 21, scope: !624)
!636 = !DILocation(line: 134, column: 19, scope: !624)
!637 = !DILocation(line: 134, column: 53, scope: !624)
!638 = !DILocation(line: 134, column: 58, scope: !624)
!639 = !DILocation(line: 134, column: 32, scope: !624)
!640 = !DILocation(line: 134, column: 30, scope: !624)
!641 = !DILocation(line: 133, column: 5, scope: !624)
!642 = distinct !{!642, !632, !643, !131}
!643 = !DILocation(line: 134, column: 66, scope: !620)
!644 = !DILocation(line: 136, column: 10, scope: !645)
!645 = distinct !DILexicalBlock(scope: !586, file: !13, line: 136, column: 9)
!646 = !DILocation(line: 136, column: 9, scope: !586)
!647 = !DILocation(line: 137, column: 9, scope: !648)
!648 = distinct !DILexicalBlock(scope: !645, file: !13, line: 136, column: 15)
!649 = !DILocation(line: 140, column: 9, scope: !650)
!650 = distinct !DILexicalBlock(scope: !586, file: !13, line: 140, column: 9)
!651 = !DILocation(line: 140, column: 16, scope: !650)
!652 = !DILocation(line: 140, column: 13, scope: !650)
!653 = !DILocation(line: 140, column: 9, scope: !586)
!654 = !DILocation(line: 141, column: 16, scope: !655)
!655 = distinct !DILexicalBlock(scope: !650, file: !13, line: 140, column: 22)
!656 = !DILocation(line: 141, column: 9, scope: !655)
!657 = !DILocalVariable(name: "spin", scope: !586, file: !13, line: 144, type: !11)
!658 = !DILocation(line: 144, column: 17, scope: !586)
!659 = !DILocation(line: 144, column: 45, scope: !586)
!660 = !DILocation(line: 144, column: 49, scope: !586)
!661 = !DILocation(line: 144, column: 24, scope: !586)
!662 = !DILocation(line: 146, column: 9, scope: !663)
!663 = distinct !DILexicalBlock(scope: !586, file: !13, line: 146, column: 9)
!664 = !DILocation(line: 146, column: 14, scope: !663)
!665 = !DILocation(line: 146, column: 9, scope: !586)
!666 = !DILocalVariable(name: "origSecHead", scope: !667, file: !13, line: 152, type: !11)
!667 = distinct !DILexicalBlock(scope: !663, file: !13, line: 146, column: 33)
!668 = !DILocation(line: 152, column: 21, scope: !667)
!669 = !DILocation(line: 152, column: 56, scope: !667)
!670 = !DILocation(line: 152, column: 62, scope: !667)
!671 = !DILocation(line: 152, column: 68, scope: !667)
!672 = !DILocation(line: 152, column: 35, scope: !667)
!673 = !DILocation(line: 153, column: 35, scope: !667)
!674 = !DILocation(line: 153, column: 33, scope: !667)
!675 = !DILocation(line: 154, column: 5, scope: !667)
!676 = !DILocation(line: 156, column: 27, scope: !586)
!677 = !DILocation(line: 156, column: 37, scope: !586)
!678 = !DILocation(line: 156, column: 43, scope: !586)
!679 = !DILocation(line: 156, column: 5, scope: !586)
!680 = !DILocation(line: 157, column: 27, scope: !586)
!681 = !DILocation(line: 157, column: 31, scope: !586)
!682 = !DILocation(line: 157, column: 37, scope: !586)
!683 = !DILocation(line: 157, column: 5, scope: !586)
!684 = !DILocation(line: 159, column: 12, scope: !586)
!685 = !DILocation(line: 159, column: 5, scope: !586)
!686 = !DILocation(line: 160, column: 1, scope: !586)
!687 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !236, file: !236, line: 201, type: !688, scopeLine: 202, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!688 = !DISubroutineType(types: !689)
!689 = !{!28, !239}
!690 = !DILocalVariable(name: "a", arg: 1, scope: !687, file: !236, line: 201, type: !239)
!691 = !DILocation(line: 201, column: 33, scope: !687)
!692 = !DILocation(line: 203, column: 5, scope: !687)
!693 = !{i64 2147944221}
!694 = !DILocalVariable(name: "tmp", scope: !687, file: !236, line: 204, type: !28)
!695 = !DILocation(line: 204, column: 15, scope: !687)
!696 = !DILocation(line: 205, column: 10, scope: !687)
!697 = !DILocation(line: 205, column: 13, scope: !687)
!698 = !DILocation(line: 204, column: 32, scope: !687)
!699 = !DILocation(line: 206, column: 5, scope: !687)
!700 = !{i64 2147944267}
!701 = !DILocation(line: 207, column: 12, scope: !687)
!702 = !DILocation(line: 207, column: 5, scope: !687)
