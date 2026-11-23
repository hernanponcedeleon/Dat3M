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
  %6 = alloca i8, align 1
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !271, !DIExpression(), !272)
    #dbg_declare(ptr %3, !273, !DIExpression(), !274)
  store i32 0, ptr %3, align 4, !dbg !274
    #dbg_declare(ptr %4, !275, !DIExpression(), !276)
  store i32 0, ptr %4, align 4, !dbg !276
    #dbg_declare(ptr %5, !277, !DIExpression(), !278)
  store i32 0, ptr %5, align 4, !dbg !278
  br label %7, !dbg !279

7:                                                ; preds = %1
    #dbg_declare(ptr %6, !280, !DIExpression(), !284)
  call void @verification_loop_begin(), !dbg !284
  br label %8, !dbg !284

8:                                                ; preds = %12, %7
  call void @verification_spin_start(), !dbg !285
  %9 = call i32 @seqcount_rbegin(ptr noundef @g_seq_cnt), !dbg !288
  store i32 %9, ptr %5, align 4, !dbg !290
  %10 = load i32, ptr @g_cs_x, align 4, !dbg !291
  store i32 %10, ptr %3, align 4, !dbg !292
  %11 = load i32, ptr @g_cs_y, align 4, !dbg !293
  store i32 %11, ptr %4, align 4, !dbg !294
  br label %12, !dbg !295

12:                                               ; preds = %8
  %13 = load i32, ptr %5, align 4, !dbg !296
  %14 = call i1 @seqcount_rend(ptr noundef @g_seq_cnt, i32 noundef %13), !dbg !296
  %15 = xor i1 %14, true, !dbg !296
  %16 = zext i1 %15 to i8, !dbg !296
  store i8 %16, ptr %6, align 1, !dbg !296
  %17 = load i8, ptr %6, align 1, !dbg !296
  %18 = trunc i8 %17 to i1, !dbg !296
  %19 = xor i1 %18, true, !dbg !296
  %20 = zext i1 %19 to i32, !dbg !296
  call void @verification_spin_end(i32 noundef %20), !dbg !296
  %21 = load i8, ptr %6, align 1, !dbg !296
  %22 = trunc i8 %21 to i1, !dbg !296
  br i1 %22, label %8, label %23, !dbg !295, !llvm.loop !297

23:                                               ; preds = %12
  br label %24, !dbg !296

24:                                               ; preds = %23
  %25 = load i32, ptr %3, align 4, !dbg !298
  %26 = load i32, ptr %4, align 4, !dbg !298
  %27 = icmp eq i32 %25, %26, !dbg !298
  br i1 %27, label %28, label %29, !dbg !301

28:                                               ; preds = %24
  br label %30, !dbg !301

29:                                               ; preds = %24
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 40, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #5, !dbg !298
  unreachable, !dbg !298

30:                                               ; preds = %28
  %31 = load i32, ptr %5, align 4, !dbg !302
  %32 = lshr i32 %31, 1, !dbg !302
  %33 = load i32, ptr %3, align 4, !dbg !302
  %34 = icmp eq i32 %32, %33, !dbg !302
  br i1 %34, label %35, label %36, !dbg !305

35:                                               ; preds = %30
  br label %37, !dbg !305

36:                                               ; preds = %30
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 41, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #5, !dbg !302
  unreachable, !dbg !302

37:                                               ; preds = %35
  br label %38, !dbg !306

38:                                               ; preds = %37
  br label %39, !dbg !307

39:                                               ; preds = %38
  %40 = load i32, ptr %3, align 4, !dbg !309
  br label %41, !dbg !309

41:                                               ; preds = %39
  %42 = load i32, ptr %4, align 4, !dbg !311
  br label %43, !dbg !311

43:                                               ; preds = %41
  %44 = load i32, ptr %2, align 4, !dbg !313
  br label %45, !dbg !313

45:                                               ; preds = %43
  br label %46, !dbg !315

46:                                               ; preds = %45
  br label %47, !dbg !313

47:                                               ; preds = %46
  br label %48, !dbg !311

48:                                               ; preds = %47
  br label %49, !dbg !309

49:                                               ; preds = %48
  br label %50, !dbg !307

50:                                               ; preds = %49
  ret void, !dbg !317
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_loop_begin() #0 !dbg !318 {
  ret void, !dbg !320
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_spin_start() #0 !dbg !321 {
  ret void, !dbg !322
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @seqcount_rbegin(ptr noundef %0) #0 !dbg !323 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !324, !DIExpression(), !325)
    #dbg_declare(ptr %3, !326, !DIExpression(), !327)
  %4 = load ptr, ptr %2, align 8, !dbg !328
  %5 = call i32 @vatomic32_read_acq(ptr noundef %4), !dbg !329
  %6 = and i32 %5, -2, !dbg !330
  store i32 %6, ptr %3, align 4, !dbg !327
  %7 = load i32, ptr %3, align 4, !dbg !331
  ret i32 %7, !dbg !332
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i1 @seqcount_rend(ptr noundef %0, i32 noundef %1) #0 !dbg !333 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !336, !DIExpression(), !337)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !338, !DIExpression(), !339)
  call void @vatomic_fence_acq(), !dbg !340
  %5 = load ptr, ptr %3, align 8, !dbg !341
  %6 = call i32 @vatomic32_read_rlx(ptr noundef %5), !dbg !342
  %7 = load i32, ptr %4, align 4, !dbg !343
  %8 = icmp eq i32 %6, %7, !dbg !344
  ret i1 %8, !dbg !345
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_spin_end(i32 noundef %0) #0 !dbg !346 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !349, !DIExpression(), !350)
  ret void, !dbg !351
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !352 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !358, !DIExpression(), !359)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !360, !srcloc !361
    #dbg_declare(ptr %3, !362, !DIExpression(), !363)
  %5 = load ptr, ptr %2, align 8, !dbg !364
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !365
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !366
  store i32 %7, ptr %4, align 4, !dbg !366
  %8 = load i32, ptr %4, align 4, !dbg !366
  store i32 %8, ptr %3, align 4, !dbg !363
  call void asm sideeffect "", "~{memory}"() #4, !dbg !367, !srcloc !368
  %9 = load i32, ptr %3, align 4, !dbg !369
  ret i32 %9, !dbg !370
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !371 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !375, !DIExpression(), !376)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !377, !DIExpression(), !378)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !379, !srcloc !380
  %6 = load ptr, ptr %3, align 8, !dbg !381
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !382
  %8 = load i32, ptr %4, align 4, !dbg !383
  store i32 %8, ptr %5, align 4, !dbg !384
  %9 = load i32, ptr %5, align 4, !dbg !384
  store atomic i32 %9, ptr %7 monotonic, align 4, !dbg !384
  call void asm sideeffect "", "~{memory}"() #4, !dbg !385, !srcloc !386
  ret void, !dbg !387
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic_fence_rel() #0 !dbg !388 {
  call void asm sideeffect "", "~{memory}"() #4, !dbg !389, !srcloc !390
  fence release, !dbg !391
  call void asm sideeffect "", "~{memory}"() #4, !dbg !392, !srcloc !393
  ret void, !dbg !394
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !395 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !396, !DIExpression(), !397)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !398, !DIExpression(), !399)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !400, !srcloc !401
  %6 = load ptr, ptr %3, align 8, !dbg !402
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !403
  %8 = load i32, ptr %4, align 4, !dbg !404
  store i32 %8, ptr %5, align 4, !dbg !405
  %9 = load i32, ptr %5, align 4, !dbg !405
  store atomic i32 %9, ptr %7 release, align 4, !dbg !405
  call void asm sideeffect "", "~{memory}"() #4, !dbg !406, !srcloc !407
  ret void, !dbg !408
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !409 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !410, !DIExpression(), !411)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !412, !srcloc !413
    #dbg_declare(ptr %3, !414, !DIExpression(), !415)
  %5 = load ptr, ptr %2, align 8, !dbg !416
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !417
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !418
  store i32 %7, ptr %4, align 4, !dbg !418
  %8 = load i32, ptr %4, align 4, !dbg !418
  store i32 %8, ptr %3, align 4, !dbg !415
  call void asm sideeffect "", "~{memory}"() #4, !dbg !419, !srcloc !420
  %9 = load i32, ptr %3, align 4, !dbg !421
  ret i32 %9, !dbg !422
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic_fence_acq() #0 !dbg !423 {
  call void asm sideeffect "", "~{memory}"() #4, !dbg !424, !srcloc !425
  fence acquire, !dbg !426
  call void asm sideeffect "", "~{memory}"() #4, !dbg !427, !srcloc !428
  ret void, !dbg !429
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
!280 = !DILocalVariable(name: "__tmp", scope: !281, file: !20, line: 33, type: !282)
!281 = distinct !DILexicalBlock(scope: !270, file: !20, line: 33, column: 5)
!282 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !7, line: 52, baseType: !283)
!283 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!284 = !DILocation(line: 33, column: 5, scope: !281)
!285 = !DILocation(line: 33, column: 5, scope: !286)
!286 = distinct !DILexicalBlock(scope: !287, file: !20, line: 33, column: 5)
!287 = distinct !DILexicalBlock(scope: !281, file: !20, line: 33, column: 5)
!288 = !DILocation(line: 34, column: 13, scope: !289)
!289 = distinct !DILexicalBlock(scope: !287, file: !20, line: 33, column: 14)
!290 = !DILocation(line: 34, column: 11, scope: !289)
!291 = !DILocation(line: 35, column: 13, scope: !289)
!292 = !DILocation(line: 35, column: 11, scope: !289)
!293 = !DILocation(line: 36, column: 13, scope: !289)
!294 = !DILocation(line: 36, column: 11, scope: !289)
!295 = !DILocation(line: 38, column: 5, scope: !287)
!296 = !DILocation(line: 38, column: 5, scope: !281)
!297 = distinct !{!297, !284, !296, !149}
!298 = !DILocation(line: 40, column: 5, scope: !299)
!299 = distinct !DILexicalBlock(scope: !300, file: !20, line: 40, column: 5)
!300 = distinct !DILexicalBlock(scope: !270, file: !20, line: 40, column: 5)
!301 = !DILocation(line: 40, column: 5, scope: !300)
!302 = !DILocation(line: 41, column: 5, scope: !303)
!303 = distinct !DILexicalBlock(scope: !304, file: !20, line: 41, column: 5)
!304 = distinct !DILexicalBlock(scope: !270, file: !20, line: 41, column: 5)
!305 = !DILocation(line: 41, column: 5, scope: !304)
!306 = !DILocation(line: 43, column: 5, scope: !270)
!307 = !DILocation(line: 43, column: 5, scope: !308)
!308 = distinct !DILexicalBlock(scope: !270, file: !20, line: 43, column: 5)
!309 = !DILocation(line: 43, column: 5, scope: !310)
!310 = distinct !DILexicalBlock(scope: !308, file: !20, line: 43, column: 5)
!311 = !DILocation(line: 43, column: 5, scope: !312)
!312 = distinct !DILexicalBlock(scope: !310, file: !20, line: 43, column: 5)
!313 = !DILocation(line: 43, column: 5, scope: !314)
!314 = distinct !DILexicalBlock(scope: !312, file: !20, line: 43, column: 5)
!315 = !DILocation(line: 43, column: 5, scope: !316)
!316 = distinct !DILexicalBlock(scope: !314, file: !20, line: 43, column: 5)
!317 = !DILocation(line: 44, column: 1, scope: !270)
!318 = distinct !DISubprogram(name: "verification_loop_begin", scope: !319, file: !319, line: 160, type: !62, scopeLine: 161, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!319 = !DIFile(filename: "libvsync/vatomic/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "8acc7bed9ebbe74ee03a85269867f499")
!320 = !DILocation(line: 163, column: 1, scope: !318)
!321 = distinct !DISubprogram(name: "verification_spin_start", scope: !319, file: !319, line: 165, type: !62, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!322 = !DILocation(line: 168, column: 1, scope: !321)
!323 = distinct !DISubprogram(name: "seqcount_rbegin", scope: !46, file: !46, line: 88, type: !242, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !74)
!324 = !DILocalVariable(name: "sc", arg: 1, scope: !323, file: !46, line: 88, type: !244)
!325 = !DILocation(line: 88, column: 29, scope: !323)
!326 = !DILocalVariable(name: "s", scope: !323, file: !46, line: 90, type: !233)
!327 = !DILocation(line: 90, column: 16, scope: !323)
!328 = !DILocation(line: 90, column: 39, scope: !323)
!329 = !DILocation(line: 90, column: 20, scope: !323)
!330 = !DILocation(line: 90, column: 43, scope: !323)
!331 = !DILocation(line: 91, column: 12, scope: !323)
!332 = !DILocation(line: 91, column: 5, scope: !323)
!333 = distinct !DISubprogram(name: "seqcount_rend", scope: !46, file: !46, line: 103, type: !334, scopeLine: 104, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !74)
!334 = !DISubroutineType(types: !335)
!335 = !{!282, !244, !233}
!336 = !DILocalVariable(name: "sc", arg: 1, scope: !333, file: !46, line: 103, type: !244)
!337 = !DILocation(line: 103, column: 27, scope: !333)
!338 = !DILocalVariable(name: "s", arg: 2, scope: !333, file: !46, line: 103, type: !233)
!339 = !DILocation(line: 103, column: 42, scope: !333)
!340 = !DILocation(line: 105, column: 5, scope: !333)
!341 = !DILocation(line: 106, column: 31, scope: !333)
!342 = !DILocation(line: 106, column: 12, scope: !333)
!343 = !DILocation(line: 106, column: 38, scope: !333)
!344 = !DILocation(line: 106, column: 35, scope: !333)
!345 = !DILocation(line: 106, column: 5, scope: !333)
!346 = distinct !DISubprogram(name: "verification_spin_end", scope: !319, file: !319, line: 170, type: !347, scopeLine: 171, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !74)
!347 = !DISubroutineType(types: !348)
!348 = !{null, !121}
!349 = !DILocalVariable(name: "v", arg: 1, scope: !346, file: !319, line: 170, type: !121)
!350 = !DILocation(line: 170, column: 27, scope: !346)
!351 = !DILocation(line: 173, column: 1, scope: !346)
!352 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !353, file: !353, line: 193, type: !354, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !74)
!353 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0c3ec6df2f26018f35fe6ca81ab8f3c9")
!354 = !DISubroutineType(types: !355)
!355 = !{!6, !356}
!356 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !357, size: 64)
!357 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !47)
!358 = !DILocalVariable(name: "a", arg: 1, scope: !352, file: !353, line: 193, type: !356)
!359 = !DILocation(line: 193, column: 39, scope: !352)
!360 = !DILocation(line: 195, column: 5, scope: !352)
!361 = !{i64 2147946484}
!362 = !DILocalVariable(name: "tmp", scope: !352, file: !353, line: 196, type: !6)
!363 = !DILocation(line: 196, column: 15, scope: !352)
!364 = !DILocation(line: 196, column: 49, scope: !352)
!365 = !DILocation(line: 196, column: 52, scope: !352)
!366 = !DILocation(line: 196, column: 32, scope: !352)
!367 = !DILocation(line: 197, column: 5, scope: !352)
!368 = !{i64 2147946524}
!369 = !DILocation(line: 198, column: 12, scope: !352)
!370 = !DILocation(line: 198, column: 5, scope: !352)
!371 = distinct !DISubprogram(name: "vatomic32_write_rlx", scope: !353, file: !353, line: 441, type: !372, scopeLine: 442, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !74)
!372 = !DISubroutineType(types: !373)
!373 = !{null, !374, !6}
!374 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 64)
!375 = !DILocalVariable(name: "a", arg: 1, scope: !371, file: !353, line: 441, type: !374)
!376 = !DILocation(line: 441, column: 34, scope: !371)
!377 = !DILocalVariable(name: "v", arg: 2, scope: !371, file: !353, line: 441, type: !6)
!378 = !DILocation(line: 441, column: 47, scope: !371)
!379 = !DILocation(line: 443, column: 5, scope: !371)
!380 = !{i64 2147947888}
!381 = !DILocation(line: 444, column: 23, scope: !371)
!382 = !DILocation(line: 444, column: 26, scope: !371)
!383 = !DILocation(line: 444, column: 30, scope: !371)
!384 = !DILocation(line: 444, column: 5, scope: !371)
!385 = !DILocation(line: 445, column: 5, scope: !371)
!386 = !{i64 2147947928}
!387 = !DILocation(line: 446, column: 1, scope: !371)
!388 = distinct !DISubprogram(name: "vatomic_fence_rel", scope: !353, file: !353, line: 49, type: !62, scopeLine: 50, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!389 = !DILocation(line: 51, column: 5, scope: !388)
!390 = !{i64 2147945780}
!391 = !DILocation(line: 53, column: 5, scope: !388)
!392 = !DILocation(line: 55, column: 5, scope: !388)
!393 = !{i64 2147945820}
!394 = !DILocation(line: 56, column: 1, scope: !388)
!395 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !353, file: !353, line: 428, type: !372, scopeLine: 429, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !74)
!396 = !DILocalVariable(name: "a", arg: 1, scope: !395, file: !353, line: 428, type: !374)
!397 = !DILocation(line: 428, column: 34, scope: !395)
!398 = !DILocalVariable(name: "v", arg: 2, scope: !395, file: !353, line: 428, type: !6)
!399 = !DILocation(line: 428, column: 47, scope: !395)
!400 = !DILocation(line: 430, column: 5, scope: !395)
!401 = !{i64 2147947810}
!402 = !DILocation(line: 431, column: 23, scope: !395)
!403 = !DILocation(line: 431, column: 26, scope: !395)
!404 = !DILocation(line: 431, column: 30, scope: !395)
!405 = !DILocation(line: 431, column: 5, scope: !395)
!406 = !DILocation(line: 432, column: 5, scope: !395)
!407 = !{i64 2147947850}
!408 = !DILocation(line: 433, column: 1, scope: !395)
!409 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !353, file: !353, line: 179, type: !354, scopeLine: 180, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !74)
!410 = !DILocalVariable(name: "a", arg: 1, scope: !409, file: !353, line: 179, type: !356)
!411 = !DILocation(line: 179, column: 39, scope: !409)
!412 = !DILocation(line: 181, column: 5, scope: !409)
!413 = !{i64 2147946406}
!414 = !DILocalVariable(name: "tmp", scope: !409, file: !353, line: 182, type: !6)
!415 = !DILocation(line: 182, column: 15, scope: !409)
!416 = !DILocation(line: 182, column: 49, scope: !409)
!417 = !DILocation(line: 182, column: 52, scope: !409)
!418 = !DILocation(line: 182, column: 32, scope: !409)
!419 = !DILocation(line: 183, column: 5, scope: !409)
!420 = !{i64 2147946446}
!421 = !DILocation(line: 184, column: 12, scope: !409)
!422 = !DILocation(line: 184, column: 5, scope: !409)
!423 = distinct !DISubprogram(name: "vatomic_fence_acq", scope: !353, file: !353, line: 34, type: !62, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!424 = !DILocation(line: 36, column: 5, scope: !423)
!425 = !{i64 2147945702}
!426 = !DILocation(line: 38, column: 5, scope: !423)
!427 = !DILocation(line: 40, column: 5, scope: !423)
!428 = !{i64 2147945742}
!429 = !DILocation(line: 41, column: 1, scope: !423)
