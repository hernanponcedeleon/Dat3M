; ModuleID = '/opt/libvsync/test/spinlock/seqcount.c'
source_filename = "/opt/libvsync/test/spinlock/seqcount.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.vatomic32_s = type { i32 }

@g_seq_cnt = dso_local global %struct.vatomic32_s zeroinitializer, align 4, !dbg !0
@g_cs_x = dso_local global i32 0, align 4, !dbg !41
@g_cs_y = dso_local global i32 0, align 4, !dbg !43
@.str = private unnamed_addr constant [7 x i8] c"a == b\00", align 1, !dbg !18
@.str.1 = private unnamed_addr constant [39 x i8] c"/opt/libvsync/test/spinlock/seqcount.c\00", align 1, !dbg !25
@__PRETTY_FUNCTION__.reader_cs = private unnamed_addr constant [26 x i8] c"void reader_cs(vuint32_t)\00", align 1, !dbg !30
@.str.2 = private unnamed_addr constant [14 x i8] c"(s >> 1) == a\00", align 1, !dbg !36

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @init() #0 !dbg !60 {
  ret void, !dbg !64
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @post() #0 !dbg !65 {
  ret void, !dbg !66
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @fini() #0 !dbg !67 {
  ret void, !dbg !68
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @check() #0 !dbg !69 {
  ret void, !dbg !70
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer_acquire(i32 noundef %0) #0 !dbg !71 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !75, !DIExpression(), !76)
  br label %3, !dbg !77

3:                                                ; preds = %1
  br label %4, !dbg !78

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !80
  br label %6, !dbg !80

6:                                                ; preds = %4
  br label %7, !dbg !82

7:                                                ; preds = %6
  br label %8, !dbg !80

8:                                                ; preds = %7
  br label %9, !dbg !78

9:                                                ; preds = %8
  ret void, !dbg !84
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer_release(i32 noundef %0) #0 !dbg !85 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !86, !DIExpression(), !87)
  br label %3, !dbg !88

3:                                                ; preds = %1
  br label %4, !dbg !89

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !91
  br label %6, !dbg !91

6:                                                ; preds = %4
  br label %7, !dbg !93

7:                                                ; preds = %6
  br label %8, !dbg !91

8:                                                ; preds = %7
  br label %9, !dbg !89

9:                                                ; preds = %8
  ret void, !dbg !95
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @reader_acquire(i32 noundef %0) #0 !dbg !96 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !97, !DIExpression(), !98)
  br label %3, !dbg !99

3:                                                ; preds = %1
  br label %4, !dbg !100

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !102
  br label %6, !dbg !102

6:                                                ; preds = %4
  br label %7, !dbg !104

7:                                                ; preds = %6
  br label %8, !dbg !102

8:                                                ; preds = %7
  br label %9, !dbg !100

9:                                                ; preds = %8
  ret void, !dbg !106
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @reader_release(i32 noundef %0) #0 !dbg !107 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !108, !DIExpression(), !109)
  br label %3, !dbg !110

3:                                                ; preds = %1
  br label %4, !dbg !111

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !113
  br label %6, !dbg !113

6:                                                ; preds = %4
  br label %7, !dbg !115

7:                                                ; preds = %6
  br label %8, !dbg !113

8:                                                ; preds = %7
  br label %9, !dbg !111

9:                                                ; preds = %8
  ret void, !dbg !117
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 !dbg !118 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i64], align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca i64, align 8
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !122, !DIExpression(), !128)
  call void @init(), !dbg !129
    #dbg_declare(ptr %3, !130, !DIExpression(), !132)
  store i64 0, ptr %3, align 8, !dbg !132
  br label %6, !dbg !133

6:                                                ; preds = %15, %0
  %7 = load i64, ptr %3, align 8, !dbg !134
  %8 = icmp ult i64 %7, 1, !dbg !136
  br i1 %8, label %9, label %18, !dbg !137

9:                                                ; preds = %6
  %10 = load i64, ptr %3, align 8, !dbg !138
  %11 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %10, !dbg !140
  %12 = load i64, ptr %3, align 8, !dbg !141
  %13 = inttoptr i64 %12 to ptr, !dbg !142
  %14 = call i32 @pthread_create(ptr noundef %11, ptr noundef null, ptr noundef @writer, ptr noundef %13) #4, !dbg !143
  br label %15, !dbg !144

15:                                               ; preds = %9
  %16 = load i64, ptr %3, align 8, !dbg !145
  %17 = add i64 %16, 1, !dbg !145
  store i64 %17, ptr %3, align 8, !dbg !145
  br label %6, !dbg !146, !llvm.loop !147

18:                                               ; preds = %6
    #dbg_declare(ptr %4, !150, !DIExpression(), !152)
  store i64 1, ptr %4, align 8, !dbg !152
  br label %19, !dbg !153

19:                                               ; preds = %28, %18
  %20 = load i64, ptr %4, align 8, !dbg !154
  %21 = icmp ult i64 %20, 3, !dbg !156
  br i1 %21, label %22, label %31, !dbg !157

22:                                               ; preds = %19
  %23 = load i64, ptr %4, align 8, !dbg !158
  %24 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %23, !dbg !160
  %25 = load i64, ptr %4, align 8, !dbg !161
  %26 = inttoptr i64 %25 to ptr, !dbg !162
  %27 = call i32 @pthread_create(ptr noundef %24, ptr noundef null, ptr noundef @reader, ptr noundef %26) #4, !dbg !163
  br label %28, !dbg !164

28:                                               ; preds = %22
  %29 = load i64, ptr %4, align 8, !dbg !165
  %30 = add i64 %29, 1, !dbg !165
  store i64 %30, ptr %4, align 8, !dbg !165
  br label %19, !dbg !166, !llvm.loop !167

31:                                               ; preds = %19
  call void @post(), !dbg !169
    #dbg_declare(ptr %5, !170, !DIExpression(), !172)
  store i64 0, ptr %5, align 8, !dbg !172
  br label %32, !dbg !173

32:                                               ; preds = %40, %31
  %33 = load i64, ptr %5, align 8, !dbg !174
  %34 = icmp ult i64 %33, 3, !dbg !176
  br i1 %34, label %35, label %43, !dbg !177

35:                                               ; preds = %32
  %36 = load i64, ptr %5, align 8, !dbg !178
  %37 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %36, !dbg !180
  %38 = load i64, ptr %37, align 8, !dbg !180
  %39 = call i32 @pthread_join(i64 noundef %38, ptr noundef null), !dbg !181
  br label %40, !dbg !182

40:                                               ; preds = %35
  %41 = load i64, ptr %5, align 8, !dbg !183
  %42 = add i64 %41, 1, !dbg !183
  store i64 %42, ptr %5, align 8, !dbg !183
  br label %32, !dbg !184, !llvm.loop !185

43:                                               ; preds = %32
  call void @check(), !dbg !187
  call void @fini(), !dbg !188
  ret i32 0, !dbg !189
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @writer(ptr noundef %0) #0 !dbg !190 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !193, !DIExpression(), !194)
    #dbg_declare(ptr %3, !195, !DIExpression(), !196)
  %4 = load ptr, ptr %2, align 8, !dbg !197
  %5 = ptrtoint ptr %4 to i64, !dbg !198
  %6 = trunc i64 %5 to i32, !dbg !199
  store i32 %6, ptr %3, align 4, !dbg !196
  %7 = load i32, ptr %3, align 4, !dbg !200
  call void @writer_acquire(i32 noundef %7), !dbg !201
  %8 = load i32, ptr %3, align 4, !dbg !202
  call void @writer_cs(i32 noundef %8), !dbg !203
  %9 = load i32, ptr %3, align 4, !dbg !204
  call void @writer_release(i32 noundef %9), !dbg !205
  ret ptr null, !dbg !206
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @reader(ptr noundef %0) #0 !dbg !207 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !208, !DIExpression(), !209)
    #dbg_declare(ptr %3, !210, !DIExpression(), !211)
  %4 = load ptr, ptr %2, align 8, !dbg !212
  %5 = ptrtoint ptr %4 to i64, !dbg !213
  %6 = trunc i64 %5 to i32, !dbg !214
  store i32 %6, ptr %3, align 4, !dbg !211
  %7 = load i32, ptr %3, align 4, !dbg !215
  call void @reader_acquire(i32 noundef %7), !dbg !216
  %8 = load i32, ptr %3, align 4, !dbg !217
  call void @reader_cs(i32 noundef %8), !dbg !218
  %9 = load i32, ptr %3, align 4, !dbg !219
  call void @reader_release(i32 noundef %9), !dbg !220
  ret ptr null, !dbg !221
}

declare i32 @pthread_join(i64 noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer_cs(i32 noundef %0) #0 !dbg !222 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !223, !DIExpression(), !224)
  br label %4, !dbg !225

4:                                                ; preds = %1
  br label %5, !dbg !226

5:                                                ; preds = %4
  %6 = load i32, ptr %2, align 4, !dbg !228
  br label %7, !dbg !228

7:                                                ; preds = %5
  br label %8, !dbg !230

8:                                                ; preds = %7
  br label %9, !dbg !228

9:                                                ; preds = %8
  br label %10, !dbg !226

10:                                               ; preds = %9
    #dbg_declare(ptr %3, !232, !DIExpression(), !234)
  %11 = call i32 @seqcount_wbegin(ptr noundef @g_seq_cnt), !dbg !235
  store i32 %11, ptr %3, align 4, !dbg !234
  %12 = load i32, ptr @g_cs_x, align 4, !dbg !236
  %13 = add i32 %12, 1, !dbg !236
  store i32 %13, ptr @g_cs_x, align 4, !dbg !236
  %14 = load i32, ptr @g_cs_y, align 4, !dbg !237
  %15 = add i32 %14, 1, !dbg !237
  store i32 %15, ptr @g_cs_y, align 4, !dbg !237
  %16 = load i32, ptr %3, align 4, !dbg !238
  call void @seqcount_wend(ptr noundef @g_seq_cnt, i32 noundef %16), !dbg !239
  ret void, !dbg !240
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @seqcount_wbegin(ptr noundef %0) #0 !dbg !241 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !245, !DIExpression(), !246)
    #dbg_declare(ptr %3, !247, !DIExpression(), !248)
  %4 = load ptr, ptr %2, align 8, !dbg !249
  %5 = call i32 @vatomic32_read_rlx(ptr noundef %4), !dbg !250
  store i32 %5, ptr %3, align 4, !dbg !248
  %6 = load ptr, ptr %2, align 8, !dbg !251
  %7 = load i32, ptr %3, align 4, !dbg !252
  %8 = add i32 %7, 1, !dbg !253
  call void @vatomic32_write_rlx(ptr noundef %6, i32 noundef %8), !dbg !254
  call void @vatomic_fence_rel(), !dbg !255
  %9 = load i32, ptr %3, align 4, !dbg !256
  ret i32 %9, !dbg !257
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @seqcount_wend(ptr noundef %0, i32 noundef %1) #0 !dbg !258 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !261, !DIExpression(), !262)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !263, !DIExpression(), !264)
  %5 = load ptr, ptr %3, align 8, !dbg !265
  %6 = load i32, ptr %4, align 4, !dbg !266
  %7 = add i32 %6, 2, !dbg !267
  call void @vatomic32_write_rel(ptr noundef %5, i32 noundef %7), !dbg !268
  ret void, !dbg !269
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @reader_cs(i32 noundef %0) #0 !dbg !270 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !271, !DIExpression(), !272)
    #dbg_declare(ptr %3, !273, !DIExpression(), !274)
  store i32 0, ptr %3, align 4, !dbg !274
    #dbg_declare(ptr %4, !275, !DIExpression(), !276)
  store i32 0, ptr %4, align 4, !dbg !276
    #dbg_declare(ptr %5, !277, !DIExpression(), !278)
  store i32 0, ptr %5, align 4, !dbg !278
  br label %6, !dbg !279

6:                                                ; preds = %10, %1
  %7 = call i32 @seqcount_rbegin(ptr noundef @g_seq_cnt), !dbg !280
  store i32 %7, ptr %5, align 4, !dbg !282
  %8 = load i32, ptr @g_cs_x, align 4, !dbg !283
  store i32 %8, ptr %3, align 4, !dbg !284
  %9 = load i32, ptr @g_cs_y, align 4, !dbg !285
  store i32 %9, ptr %4, align 4, !dbg !286
  br label %10, !dbg !287

10:                                               ; preds = %6
  %11 = load i32, ptr %5, align 4, !dbg !288
  %12 = call i1 @seqcount_rend(ptr noundef @g_seq_cnt, i32 noundef %11), !dbg !288
  %13 = xor i1 %12, true, !dbg !288
  br i1 %13, label %6, label %14, !dbg !287, !llvm.loop !289

14:                                               ; preds = %10
  %15 = load i32, ptr %3, align 4, !dbg !290
  %16 = load i32, ptr %4, align 4, !dbg !290
  %17 = icmp eq i32 %15, %16, !dbg !290
  br i1 %17, label %18, label %19, !dbg !293

18:                                               ; preds = %14
  br label %20, !dbg !293

19:                                               ; preds = %14
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 40, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #5, !dbg !290
  unreachable, !dbg !290

20:                                               ; preds = %18
  %21 = load i32, ptr %5, align 4, !dbg !294
  %22 = lshr i32 %21, 1, !dbg !294
  %23 = load i32, ptr %3, align 4, !dbg !294
  %24 = icmp eq i32 %22, %23, !dbg !294
  br i1 %24, label %25, label %26, !dbg !297

25:                                               ; preds = %20
  br label %27, !dbg !297

26:                                               ; preds = %20
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 41, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #5, !dbg !294
  unreachable, !dbg !294

27:                                               ; preds = %25
  br label %28, !dbg !298

28:                                               ; preds = %27
  br label %29, !dbg !299

29:                                               ; preds = %28
  %30 = load i32, ptr %3, align 4, !dbg !301
  br label %31, !dbg !301

31:                                               ; preds = %29
  %32 = load i32, ptr %4, align 4, !dbg !303
  br label %33, !dbg !303

33:                                               ; preds = %31
  %34 = load i32, ptr %2, align 4, !dbg !305
  br label %35, !dbg !305

35:                                               ; preds = %33
  br label %36, !dbg !307

36:                                               ; preds = %35
  br label %37, !dbg !305

37:                                               ; preds = %36
  br label %38, !dbg !303

38:                                               ; preds = %37
  br label %39, !dbg !301

39:                                               ; preds = %38
  br label %40, !dbg !299

40:                                               ; preds = %39
  ret void, !dbg !309
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @seqcount_rbegin(ptr noundef %0) #0 !dbg !310 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !311, !DIExpression(), !312)
    #dbg_declare(ptr %3, !313, !DIExpression(), !314)
  %4 = load ptr, ptr %2, align 8, !dbg !315
  %5 = call i32 @vatomic32_read_acq(ptr noundef %4), !dbg !316
  %6 = and i32 %5, -2, !dbg !317
  store i32 %6, ptr %3, align 4, !dbg !314
  %7 = load i32, ptr %3, align 4, !dbg !318
  ret i32 %7, !dbg !319
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i1 @seqcount_rend(ptr noundef %0, i32 noundef %1) #0 !dbg !320 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !325, !DIExpression(), !326)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !327, !DIExpression(), !328)
  call void @vatomic_fence_acq(), !dbg !329
  %5 = load ptr, ptr %3, align 8, !dbg !330
  %6 = call i32 @vatomic32_read_rlx(ptr noundef %5), !dbg !331
  %7 = load i32, ptr %4, align 4, !dbg !332
  %8 = icmp eq i32 %6, %7, !dbg !333
  ret i1 %8, !dbg !334
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !335 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !341, !DIExpression(), !342)
    #dbg_declare(ptr %3, !343, !DIExpression(), !344)
  %4 = load ptr, ptr %2, align 8, !dbg !345
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !346
  %6 = call i32 asm sideeffect "ldr ${0:w}, $1", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #4, !dbg !347, !srcloc !348
  store i32 %6, ptr %3, align 4, !dbg !347
  %7 = load i32, ptr %3, align 4, !dbg !349
  ret i32 %7, !dbg !350
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !351 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !355, !DIExpression(), !356)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !357, !DIExpression(), !358)
  %5 = load i32, ptr %4, align 4, !dbg !359
  %6 = load ptr, ptr %3, align 8, !dbg !360
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !361
  call void asm sideeffect "str ${0:w}, $1", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #4, !dbg !362, !srcloc !363
  ret void, !dbg !364
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic_fence_rel() #0 !dbg !365 {
  call void asm sideeffect "dmb ish", "~{memory}"() #4, !dbg !366, !srcloc !367
  ret void, !dbg !368
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !369 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !370, !DIExpression(), !371)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !372, !DIExpression(), !373)
  %5 = load i32, ptr %4, align 4, !dbg !374
  %6 = load ptr, ptr %3, align 8, !dbg !375
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !376
  call void asm sideeffect "stlr ${0:w}, $1", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #4, !dbg !377, !srcloc !378
  ret void, !dbg !379
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !380 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !381, !DIExpression(), !382)
    #dbg_declare(ptr %3, !383, !DIExpression(), !384)
  %4 = load ptr, ptr %2, align 8, !dbg !385
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !386
  %6 = call i32 asm sideeffect "ldar ${0:w}, $1", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #4, !dbg !387, !srcloc !388
  store i32 %6, ptr %3, align 4, !dbg !387
  %7 = load i32, ptr %3, align 4, !dbg !389
  ret i32 %7, !dbg !390
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic_fence_acq() #0 !dbg !391 {
  call void asm sideeffect "dmb ishld", "~{memory}"() #4, !dbg !392, !srcloc !393
  ret void, !dbg !394
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { cold noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #4 = { nounwind }
attributes #5 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!52, !53, !54, !55, !56, !57, !58}
!llvm.ident = !{!59}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_seq_cnt", scope: !2, file: !20, line: 13, type: !45, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !17, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/seqcount.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "4695b5f150ea5bdda565b37220ea83a6")
!4 = !{!5, !6, !13}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 43, baseType: !8)
!7 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !9, line: 26, baseType: !10)
!9 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !11, line: 42, baseType: !12)
!11 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!12 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 45, baseType: !14)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !15, line: 79, baseType: !16)
!15 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!16 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!17 = !{!18, !25, !30, !36, !0, !41, !43}
!18 = !DIGlobalVariableExpression(var: !19, expr: !DIExpression())
!19 = distinct !DIGlobalVariable(scope: null, file: !20, line: 40, type: !21, isLocal: true, isDefinition: true)
!20 = !DIFile(filename: "libvsync/test/spinlock/seqcount.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "4695b5f150ea5bdda565b37220ea83a6")
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 56, elements: !23)
!22 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!23 = !{!24}
!24 = !DISubrange(count: 7)
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression())
!26 = distinct !DIGlobalVariable(scope: null, file: !20, line: 40, type: !27, isLocal: true, isDefinition: true)
!27 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 312, elements: !28)
!28 = !{!29}
!29 = !DISubrange(count: 39)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(scope: null, file: !20, line: 40, type: !32, isLocal: true, isDefinition: true)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 208, elements: !34)
!33 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !22)
!34 = !{!35}
!35 = !DISubrange(count: 26)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(scope: null, file: !20, line: 41, type: !38, isLocal: true, isDefinition: true)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 112, elements: !39)
!39 = !{!40}
!40 = !DISubrange(count: 14)
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !20, line: 14, type: !6, isLocal: false, isDefinition: true)
!43 = !DIGlobalVariableExpression(var: !44, expr: !DIExpression())
!44 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !20, line: 14, type: !6, isLocal: false, isDefinition: true)
!45 = !DIDerivedType(tag: DW_TAG_typedef, name: "seqcount_t", file: !46, line: 28, baseType: !47)
!46 = !DIFile(filename: "libvsync/include/vsync/spinlock/seqcount.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "027a2fa2e7c02d9f480808800393fa53")
!47 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !48, line: 35, baseType: !49)
!48 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!49 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !48, line: 33, size: 32, align: 32, elements: !50)
!50 = !{!51}
!51 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !49, file: !48, line: 34, baseType: !6, size: 32)
!52 = !{i32 7, !"Dwarf Version", i32 5}
!53 = !{i32 2, !"Debug Info Version", i32 3}
!54 = !{i32 1, !"wchar_size", i32 4}
!55 = !{i32 8, !"PIC Level", i32 2}
!56 = !{i32 7, !"PIE Level", i32 2}
!57 = !{i32 7, !"uwtable", i32 2}
!58 = !{i32 7, !"frame-pointer", i32 1}
!59 = !{!"Debian clang version 19.1.7 (3+b1)"}
!60 = distinct !DISubprogram(name: "init", scope: !61, file: !61, line: 59, type: !62, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!61 = !DIFile(filename: "libvsync/test/include/test/boilerplate/reader_writer.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "90c8963b4d7f6f3d010798e5c37e672f")
!62 = !DISubroutineType(types: !63)
!63 = !{null}
!64 = !DILocation(line: 61, column: 1, scope: !60)
!65 = distinct !DISubprogram(name: "post", scope: !61, file: !61, line: 68, type: !62, scopeLine: 69, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!66 = !DILocation(line: 70, column: 1, scope: !65)
!67 = distinct !DISubprogram(name: "fini", scope: !61, file: !61, line: 77, type: !62, scopeLine: 78, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!68 = !DILocation(line: 79, column: 1, scope: !67)
!69 = distinct !DISubprogram(name: "check", scope: !61, file: !61, line: 86, type: !62, scopeLine: 87, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!70 = !DILocation(line: 88, column: 1, scope: !69)
!71 = distinct !DISubprogram(name: "writer_acquire", scope: !61, file: !61, line: 90, type: !72, scopeLine: 91, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !74)
!72 = !DISubroutineType(types: !73)
!73 = !{null, !6}
!74 = !{}
!75 = !DILocalVariable(name: "tid", arg: 1, scope: !71, file: !61, line: 90, type: !6)
!76 = !DILocation(line: 90, column: 26, scope: !71)
!77 = !DILocation(line: 92, column: 5, scope: !71)
!78 = !DILocation(line: 92, column: 5, scope: !79)
!79 = distinct !DILexicalBlock(scope: !71, file: !61, line: 92, column: 5)
!80 = !DILocation(line: 92, column: 5, scope: !81)
!81 = distinct !DILexicalBlock(scope: !79, file: !61, line: 92, column: 5)
!82 = !DILocation(line: 92, column: 5, scope: !83)
!83 = distinct !DILexicalBlock(scope: !81, file: !61, line: 92, column: 5)
!84 = !DILocation(line: 93, column: 1, scope: !71)
!85 = distinct !DISubprogram(name: "writer_release", scope: !61, file: !61, line: 95, type: !72, scopeLine: 96, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !74)
!86 = !DILocalVariable(name: "tid", arg: 1, scope: !85, file: !61, line: 95, type: !6)
!87 = !DILocation(line: 95, column: 26, scope: !85)
!88 = !DILocation(line: 97, column: 5, scope: !85)
!89 = !DILocation(line: 97, column: 5, scope: !90)
!90 = distinct !DILexicalBlock(scope: !85, file: !61, line: 97, column: 5)
!91 = !DILocation(line: 97, column: 5, scope: !92)
!92 = distinct !DILexicalBlock(scope: !90, file: !61, line: 97, column: 5)
!93 = !DILocation(line: 97, column: 5, scope: !94)
!94 = distinct !DILexicalBlock(scope: !92, file: !61, line: 97, column: 5)
!95 = !DILocation(line: 98, column: 1, scope: !85)
!96 = distinct !DISubprogram(name: "reader_acquire", scope: !61, file: !61, line: 100, type: !72, scopeLine: 101, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !74)
!97 = !DILocalVariable(name: "tid", arg: 1, scope: !96, file: !61, line: 100, type: !6)
!98 = !DILocation(line: 100, column: 26, scope: !96)
!99 = !DILocation(line: 102, column: 5, scope: !96)
!100 = !DILocation(line: 102, column: 5, scope: !101)
!101 = distinct !DILexicalBlock(scope: !96, file: !61, line: 102, column: 5)
!102 = !DILocation(line: 102, column: 5, scope: !103)
!103 = distinct !DILexicalBlock(scope: !101, file: !61, line: 102, column: 5)
!104 = !DILocation(line: 102, column: 5, scope: !105)
!105 = distinct !DILexicalBlock(scope: !103, file: !61, line: 102, column: 5)
!106 = !DILocation(line: 103, column: 1, scope: !96)
!107 = distinct !DISubprogram(name: "reader_release", scope: !61, file: !61, line: 105, type: !72, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !74)
!108 = !DILocalVariable(name: "tid", arg: 1, scope: !107, file: !61, line: 105, type: !6)
!109 = !DILocation(line: 105, column: 26, scope: !107)
!110 = !DILocation(line: 107, column: 5, scope: !107)
!111 = !DILocation(line: 107, column: 5, scope: !112)
!112 = distinct !DILexicalBlock(scope: !107, file: !61, line: 107, column: 5)
!113 = !DILocation(line: 107, column: 5, scope: !114)
!114 = distinct !DILexicalBlock(scope: !112, file: !61, line: 107, column: 5)
!115 = !DILocation(line: 107, column: 5, scope: !116)
!116 = distinct !DILexicalBlock(scope: !114, file: !61, line: 107, column: 5)
!117 = !DILocation(line: 108, column: 1, scope: !107)
!118 = distinct !DISubprogram(name: "main", scope: !61, file: !61, line: 162, type: !119, scopeLine: 163, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !74)
!119 = !DISubroutineType(types: !120)
!120 = !{!121}
!121 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!122 = !DILocalVariable(name: "t", scope: !118, file: !61, line: 164, type: !123)
!123 = !DICompositeType(tag: DW_TAG_array_type, baseType: !124, size: 192, elements: !126)
!124 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !125, line: 27, baseType: !16)
!125 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!126 = !{!127}
!127 = !DISubrange(count: 3)
!128 = !DILocation(line: 164, column: 15, scope: !118)
!129 = !DILocation(line: 171, column: 5, scope: !118)
!130 = !DILocalVariable(name: "i", scope: !131, file: !61, line: 173, type: !13)
!131 = distinct !DILexicalBlock(scope: !118, file: !61, line: 173, column: 5)
!132 = !DILocation(line: 173, column: 21, scope: !131)
!133 = !DILocation(line: 173, column: 10, scope: !131)
!134 = !DILocation(line: 173, column: 28, scope: !135)
!135 = distinct !DILexicalBlock(scope: !131, file: !61, line: 173, column: 5)
!136 = !DILocation(line: 173, column: 30, scope: !135)
!137 = !DILocation(line: 173, column: 5, scope: !131)
!138 = !DILocation(line: 174, column: 33, scope: !139)
!139 = distinct !DILexicalBlock(scope: !135, file: !61, line: 173, column: 47)
!140 = !DILocation(line: 174, column: 31, scope: !139)
!141 = !DILocation(line: 174, column: 56, scope: !139)
!142 = !DILocation(line: 174, column: 48, scope: !139)
!143 = !DILocation(line: 174, column: 15, scope: !139)
!144 = !DILocation(line: 175, column: 5, scope: !139)
!145 = !DILocation(line: 173, column: 43, scope: !135)
!146 = !DILocation(line: 173, column: 5, scope: !135)
!147 = distinct !{!147, !137, !148, !149}
!148 = !DILocation(line: 175, column: 5, scope: !131)
!149 = !{!"llvm.loop.mustprogress"}
!150 = !DILocalVariable(name: "i", scope: !151, file: !61, line: 177, type: !13)
!151 = distinct !DILexicalBlock(scope: !118, file: !61, line: 177, column: 5)
!152 = !DILocation(line: 177, column: 21, scope: !151)
!153 = !DILocation(line: 177, column: 10, scope: !151)
!154 = !DILocation(line: 177, column: 35, scope: !155)
!155 = distinct !DILexicalBlock(scope: !151, file: !61, line: 177, column: 5)
!156 = !DILocation(line: 177, column: 37, scope: !155)
!157 = !DILocation(line: 177, column: 5, scope: !151)
!158 = !DILocation(line: 178, column: 33, scope: !159)
!159 = distinct !DILexicalBlock(scope: !155, file: !61, line: 177, column: 54)
!160 = !DILocation(line: 178, column: 31, scope: !159)
!161 = !DILocation(line: 178, column: 56, scope: !159)
!162 = !DILocation(line: 178, column: 48, scope: !159)
!163 = !DILocation(line: 178, column: 15, scope: !159)
!164 = !DILocation(line: 179, column: 5, scope: !159)
!165 = !DILocation(line: 177, column: 50, scope: !155)
!166 = !DILocation(line: 177, column: 5, scope: !155)
!167 = distinct !{!167, !157, !168, !149}
!168 = !DILocation(line: 179, column: 5, scope: !151)
!169 = !DILocation(line: 181, column: 5, scope: !118)
!170 = !DILocalVariable(name: "i", scope: !171, file: !61, line: 183, type: !13)
!171 = distinct !DILexicalBlock(scope: !118, file: !61, line: 183, column: 5)
!172 = !DILocation(line: 183, column: 21, scope: !171)
!173 = !DILocation(line: 183, column: 10, scope: !171)
!174 = !DILocation(line: 183, column: 28, scope: !175)
!175 = distinct !DILexicalBlock(scope: !171, file: !61, line: 183, column: 5)
!176 = !DILocation(line: 183, column: 30, scope: !175)
!177 = !DILocation(line: 183, column: 5, scope: !171)
!178 = !DILocation(line: 184, column: 30, scope: !179)
!179 = distinct !DILexicalBlock(scope: !175, file: !61, line: 183, column: 47)
!180 = !DILocation(line: 184, column: 28, scope: !179)
!181 = !DILocation(line: 184, column: 15, scope: !179)
!182 = !DILocation(line: 185, column: 5, scope: !179)
!183 = !DILocation(line: 183, column: 43, scope: !175)
!184 = !DILocation(line: 183, column: 5, scope: !175)
!185 = distinct !{!185, !177, !186, !149}
!186 = !DILocation(line: 185, column: 5, scope: !171)
!187 = !DILocation(line: 192, column: 5, scope: !118)
!188 = !DILocation(line: 193, column: 5, scope: !118)
!189 = !DILocation(line: 195, column: 5, scope: !118)
!190 = distinct !DISubprogram(name: "writer", scope: !61, file: !61, line: 141, type: !191, scopeLine: 142, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !74)
!191 = !DISubroutineType(types: !192)
!192 = !{!5, !5}
!193 = !DILocalVariable(name: "arg", arg: 1, scope: !190, file: !61, line: 141, type: !5)
!194 = !DILocation(line: 141, column: 14, scope: !190)
!195 = !DILocalVariable(name: "tid", scope: !190, file: !61, line: 143, type: !6)
!196 = !DILocation(line: 143, column: 15, scope: !190)
!197 = !DILocation(line: 143, column: 44, scope: !190)
!198 = !DILocation(line: 143, column: 32, scope: !190)
!199 = !DILocation(line: 143, column: 21, scope: !190)
!200 = !DILocation(line: 144, column: 20, scope: !190)
!201 = !DILocation(line: 144, column: 5, scope: !190)
!202 = !DILocation(line: 145, column: 15, scope: !190)
!203 = !DILocation(line: 145, column: 5, scope: !190)
!204 = !DILocation(line: 146, column: 20, scope: !190)
!205 = !DILocation(line: 146, column: 5, scope: !190)
!206 = !DILocation(line: 147, column: 5, scope: !190)
!207 = distinct !DISubprogram(name: "reader", scope: !61, file: !61, line: 151, type: !191, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !74)
!208 = !DILocalVariable(name: "arg", arg: 1, scope: !207, file: !61, line: 151, type: !5)
!209 = !DILocation(line: 151, column: 14, scope: !207)
!210 = !DILocalVariable(name: "tid", scope: !207, file: !61, line: 153, type: !6)
!211 = !DILocation(line: 153, column: 15, scope: !207)
!212 = !DILocation(line: 153, column: 44, scope: !207)
!213 = !DILocation(line: 153, column: 32, scope: !207)
!214 = !DILocation(line: 153, column: 21, scope: !207)
!215 = !DILocation(line: 154, column: 20, scope: !207)
!216 = !DILocation(line: 154, column: 5, scope: !207)
!217 = !DILocation(line: 155, column: 15, scope: !207)
!218 = !DILocation(line: 155, column: 5, scope: !207)
!219 = !DILocation(line: 156, column: 20, scope: !207)
!220 = !DILocation(line: 156, column: 5, scope: !207)
!221 = !DILocation(line: 158, column: 5, scope: !207)
!222 = distinct !DISubprogram(name: "writer_cs", scope: !20, file: !20, line: 17, type: !72, scopeLine: 18, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !74)
!223 = !DILocalVariable(name: "tid", arg: 1, scope: !222, file: !20, line: 17, type: !6)
!224 = !DILocation(line: 17, column: 21, scope: !222)
!225 = !DILocation(line: 19, column: 5, scope: !222)
!226 = !DILocation(line: 19, column: 5, scope: !227)
!227 = distinct !DILexicalBlock(scope: !222, file: !20, line: 19, column: 5)
!228 = !DILocation(line: 19, column: 5, scope: !229)
!229 = distinct !DILexicalBlock(scope: !227, file: !20, line: 19, column: 5)
!230 = !DILocation(line: 19, column: 5, scope: !231)
!231 = distinct !DILexicalBlock(scope: !229, file: !20, line: 19, column: 5)
!232 = !DILocalVariable(name: "s", scope: !222, file: !20, line: 20, type: !233)
!233 = !DIDerivedType(tag: DW_TAG_typedef, name: "seqvalue_t", file: !46, line: 29, baseType: !6)
!234 = !DILocation(line: 20, column: 16, scope: !222)
!235 = !DILocation(line: 20, column: 20, scope: !222)
!236 = !DILocation(line: 21, column: 11, scope: !222)
!237 = !DILocation(line: 22, column: 11, scope: !222)
!238 = !DILocation(line: 23, column: 31, scope: !222)
!239 = !DILocation(line: 23, column: 5, scope: !222)
!240 = !DILocation(line: 24, column: 1, scope: !222)
!241 = distinct !DISubprogram(name: "seqcount_wbegin", scope: !46, file: !46, line: 61, type: !242, scopeLine: 62, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !74)
!242 = !DISubroutineType(types: !243)
!243 = !{!233, !244}
!244 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !45, size: 64)
!245 = !DILocalVariable(name: "sc", arg: 1, scope: !241, file: !46, line: 61, type: !244)
!246 = !DILocation(line: 61, column: 29, scope: !241)
!247 = !DILocalVariable(name: "s", scope: !241, file: !46, line: 63, type: !233)
!248 = !DILocation(line: 63, column: 16, scope: !241)
!249 = !DILocation(line: 63, column: 39, scope: !241)
!250 = !DILocation(line: 63, column: 20, scope: !241)
!251 = !DILocation(line: 64, column: 25, scope: !241)
!252 = !DILocation(line: 64, column: 29, scope: !241)
!253 = !DILocation(line: 64, column: 31, scope: !241)
!254 = !DILocation(line: 64, column: 5, scope: !241)
!255 = !DILocation(line: 65, column: 5, scope: !241)
!256 = !DILocation(line: 66, column: 12, scope: !241)
!257 = !DILocation(line: 66, column: 5, scope: !241)
!258 = distinct !DISubprogram(name: "seqcount_wend", scope: !46, file: !46, line: 75, type: !259, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !74)
!259 = !DISubroutineType(types: !260)
!260 = !{null, !244, !233}
!261 = !DILocalVariable(name: "sc", arg: 1, scope: !258, file: !46, line: 75, type: !244)
!262 = !DILocation(line: 75, column: 27, scope: !258)
!263 = !DILocalVariable(name: "s", arg: 2, scope: !258, file: !46, line: 75, type: !233)
!264 = !DILocation(line: 75, column: 42, scope: !258)
!265 = !DILocation(line: 77, column: 25, scope: !258)
!266 = !DILocation(line: 77, column: 29, scope: !258)
!267 = !DILocation(line: 77, column: 31, scope: !258)
!268 = !DILocation(line: 77, column: 5, scope: !258)
!269 = !DILocation(line: 78, column: 1, scope: !258)
!270 = distinct !DISubprogram(name: "reader_cs", scope: !20, file: !20, line: 27, type: !72, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !74)
!271 = !DILocalVariable(name: "tid", arg: 1, scope: !270, file: !20, line: 27, type: !6)
!272 = !DILocation(line: 27, column: 21, scope: !270)
!273 = !DILocalVariable(name: "a", scope: !270, file: !20, line: 29, type: !6)
!274 = !DILocation(line: 29, column: 15, scope: !270)
!275 = !DILocalVariable(name: "b", scope: !270, file: !20, line: 30, type: !6)
!276 = !DILocation(line: 30, column: 15, scope: !270)
!277 = !DILocalVariable(name: "s", scope: !270, file: !20, line: 31, type: !233)
!278 = !DILocation(line: 31, column: 16, scope: !270)
!279 = !DILocation(line: 33, column: 5, scope: !270)
!280 = !DILocation(line: 34, column: 13, scope: !281)
!281 = distinct !DILexicalBlock(scope: !270, file: !20, line: 33, column: 14)
!282 = !DILocation(line: 34, column: 11, scope: !281)
!283 = !DILocation(line: 35, column: 13, scope: !281)
!284 = !DILocation(line: 35, column: 11, scope: !281)
!285 = !DILocation(line: 36, column: 13, scope: !281)
!286 = !DILocation(line: 36, column: 11, scope: !281)
!287 = !DILocation(line: 37, column: 5, scope: !281)
!288 = !DILocation(line: 38, column: 5, scope: !270)
!289 = distinct !{!289, !279, !288, !149}
!290 = !DILocation(line: 40, column: 5, scope: !291)
!291 = distinct !DILexicalBlock(scope: !292, file: !20, line: 40, column: 5)
!292 = distinct !DILexicalBlock(scope: !270, file: !20, line: 40, column: 5)
!293 = !DILocation(line: 40, column: 5, scope: !292)
!294 = !DILocation(line: 41, column: 5, scope: !295)
!295 = distinct !DILexicalBlock(scope: !296, file: !20, line: 41, column: 5)
!296 = distinct !DILexicalBlock(scope: !270, file: !20, line: 41, column: 5)
!297 = !DILocation(line: 41, column: 5, scope: !296)
!298 = !DILocation(line: 43, column: 5, scope: !270)
!299 = !DILocation(line: 43, column: 5, scope: !300)
!300 = distinct !DILexicalBlock(scope: !270, file: !20, line: 43, column: 5)
!301 = !DILocation(line: 43, column: 5, scope: !302)
!302 = distinct !DILexicalBlock(scope: !300, file: !20, line: 43, column: 5)
!303 = !DILocation(line: 43, column: 5, scope: !304)
!304 = distinct !DILexicalBlock(scope: !302, file: !20, line: 43, column: 5)
!305 = !DILocation(line: 43, column: 5, scope: !306)
!306 = distinct !DILexicalBlock(scope: !304, file: !20, line: 43, column: 5)
!307 = !DILocation(line: 43, column: 5, scope: !308)
!308 = distinct !DILexicalBlock(scope: !306, file: !20, line: 43, column: 5)
!309 = !DILocation(line: 44, column: 1, scope: !270)
!310 = distinct !DISubprogram(name: "seqcount_rbegin", scope: !46, file: !46, line: 88, type: !242, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !74)
!311 = !DILocalVariable(name: "sc", arg: 1, scope: !310, file: !46, line: 88, type: !244)
!312 = !DILocation(line: 88, column: 29, scope: !310)
!313 = !DILocalVariable(name: "s", scope: !310, file: !46, line: 90, type: !233)
!314 = !DILocation(line: 90, column: 16, scope: !310)
!315 = !DILocation(line: 90, column: 39, scope: !310)
!316 = !DILocation(line: 90, column: 20, scope: !310)
!317 = !DILocation(line: 90, column: 43, scope: !310)
!318 = !DILocation(line: 91, column: 12, scope: !310)
!319 = !DILocation(line: 91, column: 5, scope: !310)
!320 = distinct !DISubprogram(name: "seqcount_rend", scope: !46, file: !46, line: 103, type: !321, scopeLine: 104, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !74)
!321 = !DISubroutineType(types: !322)
!322 = !{!323, !244, !233}
!323 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !7, line: 52, baseType: !324)
!324 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!325 = !DILocalVariable(name: "sc", arg: 1, scope: !320, file: !46, line: 103, type: !244)
!326 = !DILocation(line: 103, column: 27, scope: !320)
!327 = !DILocalVariable(name: "s", arg: 2, scope: !320, file: !46, line: 103, type: !233)
!328 = !DILocation(line: 103, column: 42, scope: !320)
!329 = !DILocation(line: 105, column: 5, scope: !320)
!330 = !DILocation(line: 106, column: 31, scope: !320)
!331 = !DILocation(line: 106, column: 12, scope: !320)
!332 = !DILocation(line: 106, column: 38, scope: !320)
!333 = !DILocation(line: 106, column: 35, scope: !320)
!334 = !DILocation(line: 106, column: 5, scope: !320)
!335 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !336, file: !336, line: 102, type: !337, scopeLine: 103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !74)
!336 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm64.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "fdf32aac19644e8cdd66098661af228a")
!337 = !DISubroutineType(types: !338)
!338 = !{!6, !339}
!339 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !340, size: 64)
!340 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !47)
!341 = !DILocalVariable(name: "a", arg: 1, scope: !335, file: !336, line: 102, type: !339)
!342 = !DILocation(line: 102, column: 39, scope: !335)
!343 = !DILocalVariable(name: "val", scope: !335, file: !336, line: 104, type: !6)
!344 = !DILocation(line: 104, column: 15, scope: !335)
!345 = !DILocation(line: 107, column: 32, scope: !335)
!346 = !DILocation(line: 107, column: 35, scope: !335)
!347 = !DILocation(line: 105, column: 5, scope: !335)
!348 = !{i64 394335}
!349 = !DILocation(line: 109, column: 12, scope: !335)
!350 = !DILocation(line: 109, column: 5, scope: !335)
!351 = distinct !DISubprogram(name: "vatomic32_write_rlx", scope: !336, file: !336, line: 242, type: !352, scopeLine: 243, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !74)
!352 = !DISubroutineType(types: !353)
!353 = !{null, !354, !6}
!354 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 64)
!355 = !DILocalVariable(name: "a", arg: 1, scope: !351, file: !336, line: 242, type: !354)
!356 = !DILocation(line: 242, column: 34, scope: !351)
!357 = !DILocalVariable(name: "v", arg: 2, scope: !351, file: !336, line: 242, type: !6)
!358 = !DILocation(line: 242, column: 47, scope: !351)
!359 = !DILocation(line: 246, column: 32, scope: !351)
!360 = !DILocation(line: 246, column: 44, scope: !351)
!361 = !DILocation(line: 246, column: 47, scope: !351)
!362 = !DILocation(line: 244, column: 5, scope: !351)
!363 = !{i64 398719}
!364 = !DILocation(line: 248, column: 1, scope: !351)
!365 = distinct !DISubprogram(name: "vatomic_fence_rel", scope: !336, file: !336, line: 51, type: !62, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!366 = !DILocation(line: 53, column: 5, scope: !365)
!367 = !{i64 392796}
!368 = !DILocation(line: 54, column: 1, scope: !365)
!369 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !336, file: !336, line: 228, type: !352, scopeLine: 229, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !74)
!370 = !DILocalVariable(name: "a", arg: 1, scope: !369, file: !336, line: 228, type: !354)
!371 = !DILocation(line: 228, column: 34, scope: !369)
!372 = !DILocalVariable(name: "v", arg: 2, scope: !369, file: !336, line: 228, type: !6)
!373 = !DILocation(line: 228, column: 47, scope: !369)
!374 = !DILocation(line: 232, column: 32, scope: !369)
!375 = !DILocation(line: 232, column: 44, scope: !369)
!376 = !DILocation(line: 232, column: 47, scope: !369)
!377 = !DILocation(line: 230, column: 5, scope: !369)
!378 = !{i64 398249}
!379 = !DILocation(line: 234, column: 1, scope: !369)
!380 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !336, file: !336, line: 86, type: !337, scopeLine: 87, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !74)
!381 = !DILocalVariable(name: "a", arg: 1, scope: !380, file: !336, line: 86, type: !339)
!382 = !DILocation(line: 86, column: 39, scope: !380)
!383 = !DILocalVariable(name: "val", scope: !380, file: !336, line: 88, type: !6)
!384 = !DILocation(line: 88, column: 15, scope: !380)
!385 = !DILocation(line: 91, column: 32, scope: !380)
!386 = !DILocation(line: 91, column: 35, scope: !380)
!387 = !DILocation(line: 89, column: 5, scope: !380)
!388 = !{i64 393833}
!389 = !DILocation(line: 93, column: 12, scope: !380)
!390 = !DILocation(line: 93, column: 5, scope: !380)
!391 = distinct !DISubprogram(name: "vatomic_fence_acq", scope: !336, file: !336, line: 43, type: !62, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!392 = !DILocation(line: 45, column: 5, scope: !391)
!393 = !{i64 392638}
!394 = !DILocation(line: 46, column: 1, scope: !391)
