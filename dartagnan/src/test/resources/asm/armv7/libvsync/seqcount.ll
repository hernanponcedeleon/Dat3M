; ModuleID = '/opt/libvsync/test/spinlock/seqcount.c'
source_filename = "/opt/libvsync/test/spinlock/seqcount.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.vatomic32_s = type { i32 }

@g_seq_cnt = dso_local global %struct.vatomic32_s zeroinitializer, align 4, !dbg !0
@g_cs_x = dso_local global i32 0, align 4, !dbg !40
@g_cs_y = dso_local global i32 0, align 4, !dbg !42
@.str = private unnamed_addr constant [7 x i8] c"a == b\00", align 1, !dbg !17
@.str.1 = private unnamed_addr constant [39 x i8] c"/opt/libvsync/test/spinlock/seqcount.c\00", align 1, !dbg !24
@__PRETTY_FUNCTION__.reader_cs = private unnamed_addr constant [26 x i8] c"void reader_cs(vuint32_t)\00", align 1, !dbg !29
@.str.2 = private unnamed_addr constant [14 x i8] c"(s >> 1) == a\00", align 1, !dbg !35

; Function Attrs: noinline nounwind optnone
define dso_local void @init() #0 !dbg !59 {
  ret void, !dbg !63
}

; Function Attrs: noinline nounwind optnone
define dso_local void @post() #0 !dbg !64 {
  ret void, !dbg !65
}

; Function Attrs: noinline nounwind optnone
define dso_local void @fini() #0 !dbg !66 {
  ret void, !dbg !67
}

; Function Attrs: noinline nounwind optnone
define dso_local void @check() #0 !dbg !68 {
  ret void, !dbg !69
}

; Function Attrs: noinline nounwind optnone
define dso_local void @writer_acquire(i32 noundef %0) #0 !dbg !70 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !74, !DIExpression(), !75)
  br label %3, !dbg !76

3:                                                ; preds = %1
  br label %4, !dbg !77

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !79
  br label %6, !dbg !79

6:                                                ; preds = %4
  br label %7, !dbg !81

7:                                                ; preds = %6
  br label %8, !dbg !79

8:                                                ; preds = %7
  br label %9, !dbg !77

9:                                                ; preds = %8
  ret void, !dbg !83
}

; Function Attrs: noinline nounwind optnone
define dso_local void @writer_release(i32 noundef %0) #0 !dbg !84 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !85, !DIExpression(), !86)
  br label %3, !dbg !87

3:                                                ; preds = %1
  br label %4, !dbg !88

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !90
  br label %6, !dbg !90

6:                                                ; preds = %4
  br label %7, !dbg !92

7:                                                ; preds = %6
  br label %8, !dbg !90

8:                                                ; preds = %7
  br label %9, !dbg !88

9:                                                ; preds = %8
  ret void, !dbg !94
}

; Function Attrs: noinline nounwind optnone
define dso_local void @reader_acquire(i32 noundef %0) #0 !dbg !95 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !96, !DIExpression(), !97)
  br label %3, !dbg !98

3:                                                ; preds = %1
  br label %4, !dbg !99

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !101
  br label %6, !dbg !101

6:                                                ; preds = %4
  br label %7, !dbg !103

7:                                                ; preds = %6
  br label %8, !dbg !101

8:                                                ; preds = %7
  br label %9, !dbg !99

9:                                                ; preds = %8
  ret void, !dbg !105
}

; Function Attrs: noinline nounwind optnone
define dso_local void @reader_release(i32 noundef %0) #0 !dbg !106 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !107, !DIExpression(), !108)
  br label %3, !dbg !109

3:                                                ; preds = %1
  br label %4, !dbg !110

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !112
  br label %6, !dbg !112

6:                                                ; preds = %4
  br label %7, !dbg !114

7:                                                ; preds = %6
  br label %8, !dbg !112

8:                                                ; preds = %7
  br label %9, !dbg !110

9:                                                ; preds = %8
  ret void, !dbg !116
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !117 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !121, !DIExpression(), !128)
  call void @init(), !dbg !129
    #dbg_declare(ptr %3, !130, !DIExpression(), !132)
  store i32 0, ptr %3, align 4, !dbg !132
  br label %6, !dbg !133

6:                                                ; preds = %15, %0
  %7 = load i32, ptr %3, align 4, !dbg !134
  %8 = icmp ult i32 %7, 1, !dbg !136
  br i1 %8, label %9, label %18, !dbg !137

9:                                                ; preds = %6
  %10 = load i32, ptr %3, align 4, !dbg !138
  %11 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %10, !dbg !140
  %12 = load i32, ptr %3, align 4, !dbg !141
  %13 = inttoptr i32 %12 to ptr, !dbg !142
  %14 = call i32 @pthread_create(ptr noundef %11, ptr noundef null, ptr noundef @writer, ptr noundef %13) #4, !dbg !143
  br label %15, !dbg !144

15:                                               ; preds = %9
  %16 = load i32, ptr %3, align 4, !dbg !145
  %17 = add i32 %16, 1, !dbg !145
  store i32 %17, ptr %3, align 4, !dbg !145
  br label %6, !dbg !146, !llvm.loop !147

18:                                               ; preds = %6
    #dbg_declare(ptr %4, !150, !DIExpression(), !152)
  store i32 1, ptr %4, align 4, !dbg !152
  br label %19, !dbg !153

19:                                               ; preds = %28, %18
  %20 = load i32, ptr %4, align 4, !dbg !154
  %21 = icmp ult i32 %20, 3, !dbg !156
  br i1 %21, label %22, label %31, !dbg !157

22:                                               ; preds = %19
  %23 = load i32, ptr %4, align 4, !dbg !158
  %24 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %23, !dbg !160
  %25 = load i32, ptr %4, align 4, !dbg !161
  %26 = inttoptr i32 %25 to ptr, !dbg !162
  %27 = call i32 @pthread_create(ptr noundef %24, ptr noundef null, ptr noundef @reader, ptr noundef %26) #4, !dbg !163
  br label %28, !dbg !164

28:                                               ; preds = %22
  %29 = load i32, ptr %4, align 4, !dbg !165
  %30 = add i32 %29, 1, !dbg !165
  store i32 %30, ptr %4, align 4, !dbg !165
  br label %19, !dbg !166, !llvm.loop !167

31:                                               ; preds = %19
  call void @post(), !dbg !169
    #dbg_declare(ptr %5, !170, !DIExpression(), !172)
  store i32 0, ptr %5, align 4, !dbg !172
  br label %32, !dbg !173

32:                                               ; preds = %40, %31
  %33 = load i32, ptr %5, align 4, !dbg !174
  %34 = icmp ult i32 %33, 3, !dbg !176
  br i1 %34, label %35, label %43, !dbg !177

35:                                               ; preds = %32
  %36 = load i32, ptr %5, align 4, !dbg !178
  %37 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %36, !dbg !180
  %38 = load i32, ptr %37, align 4, !dbg !180
  %39 = call i32 @pthread_join(i32 noundef %38, ptr noundef null), !dbg !181
  br label %40, !dbg !182

40:                                               ; preds = %35
  %41 = load i32, ptr %5, align 4, !dbg !183
  %42 = add i32 %41, 1, !dbg !183
  store i32 %42, ptr %5, align 4, !dbg !183
  br label %32, !dbg !184, !llvm.loop !185

43:                                               ; preds = %32
  call void @check(), !dbg !187
  call void @fini(), !dbg !188
  ret i32 0, !dbg !189
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define internal ptr @writer(ptr noundef %0) #0 !dbg !190 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !193, !DIExpression(), !194)
    #dbg_declare(ptr %3, !195, !DIExpression(), !196)
  %4 = load ptr, ptr %2, align 4, !dbg !197
  %5 = ptrtoint ptr %4 to i32, !dbg !198
  store i32 %5, ptr %3, align 4, !dbg !196
  %6 = load i32, ptr %3, align 4, !dbg !199
  call void @writer_acquire(i32 noundef %6), !dbg !200
  %7 = load i32, ptr %3, align 4, !dbg !201
  call void @writer_cs(i32 noundef %7), !dbg !202
  %8 = load i32, ptr %3, align 4, !dbg !203
  call void @writer_release(i32 noundef %8), !dbg !204
  ret ptr null, !dbg !205
}

; Function Attrs: noinline nounwind optnone
define internal ptr @reader(ptr noundef %0) #0 !dbg !206 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !207, !DIExpression(), !208)
    #dbg_declare(ptr %3, !209, !DIExpression(), !210)
  %4 = load ptr, ptr %2, align 4, !dbg !211
  %5 = ptrtoint ptr %4 to i32, !dbg !212
  store i32 %5, ptr %3, align 4, !dbg !210
  %6 = load i32, ptr %3, align 4, !dbg !213
  call void @reader_acquire(i32 noundef %6), !dbg !214
  %7 = load i32, ptr %3, align 4, !dbg !215
  call void @reader_cs(i32 noundef %7), !dbg !216
  %8 = load i32, ptr %3, align 4, !dbg !217
  call void @reader_release(i32 noundef %8), !dbg !218
  ret ptr null, !dbg !219
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define dso_local void @writer_cs(i32 noundef %0) #0 !dbg !220 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !221, !DIExpression(), !222)
  br label %4, !dbg !223

4:                                                ; preds = %1
  br label %5, !dbg !224

5:                                                ; preds = %4
  %6 = load i32, ptr %2, align 4, !dbg !226
  br label %7, !dbg !226

7:                                                ; preds = %5
  br label %8, !dbg !228

8:                                                ; preds = %7
  br label %9, !dbg !226

9:                                                ; preds = %8
  br label %10, !dbg !224

10:                                               ; preds = %9
    #dbg_declare(ptr %3, !230, !DIExpression(), !232)
  %11 = call i32 @seqcount_wbegin(ptr noundef @g_seq_cnt), !dbg !233
  store i32 %11, ptr %3, align 4, !dbg !232
  %12 = load i32, ptr @g_cs_x, align 4, !dbg !234
  %13 = add i32 %12, 1, !dbg !234
  store i32 %13, ptr @g_cs_x, align 4, !dbg !234
  %14 = load i32, ptr @g_cs_y, align 4, !dbg !235
  %15 = add i32 %14, 1, !dbg !235
  store i32 %15, ptr @g_cs_y, align 4, !dbg !235
  %16 = load i32, ptr %3, align 4, !dbg !236
  call void @seqcount_wend(ptr noundef @g_seq_cnt, i32 noundef %16), !dbg !237
  ret void, !dbg !238
}

; Function Attrs: noinline nounwind optnone
define internal i32 @seqcount_wbegin(ptr noundef %0) #0 !dbg !239 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !243, !DIExpression(), !244)
    #dbg_declare(ptr %3, !245, !DIExpression(), !246)
  %4 = load ptr, ptr %2, align 4, !dbg !247
  %5 = call i32 @vatomic32_read_rlx(ptr noundef %4), !dbg !248
  store i32 %5, ptr %3, align 4, !dbg !246
  %6 = load ptr, ptr %2, align 4, !dbg !249
  %7 = load i32, ptr %3, align 4, !dbg !250
  %8 = add i32 %7, 1, !dbg !251
  call void @vatomic32_write_rlx(ptr noundef %6, i32 noundef %8), !dbg !252
  call void @vatomic_fence_rel(), !dbg !253
  %9 = load i32, ptr %3, align 4, !dbg !254
  ret i32 %9, !dbg !255
}

; Function Attrs: noinline nounwind optnone
define internal void @seqcount_wend(ptr noundef %0, i32 noundef %1) #0 !dbg !256 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !259, !DIExpression(), !260)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !261, !DIExpression(), !262)
  %5 = load ptr, ptr %3, align 4, !dbg !263
  %6 = load i32, ptr %4, align 4, !dbg !264
  %7 = add i32 %6, 2, !dbg !265
  call void @vatomic32_write_rel(ptr noundef %5, i32 noundef %7), !dbg !266
  ret void, !dbg !267
}

; Function Attrs: noinline nounwind optnone
define dso_local void @reader_cs(i32 noundef %0) #0 !dbg !268 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i8, align 1
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !269, !DIExpression(), !270)
    #dbg_declare(ptr %3, !271, !DIExpression(), !272)
  store i32 0, ptr %3, align 4, !dbg !272
    #dbg_declare(ptr %4, !273, !DIExpression(), !274)
  store i32 0, ptr %4, align 4, !dbg !274
    #dbg_declare(ptr %5, !275, !DIExpression(), !276)
  store i32 0, ptr %5, align 4, !dbg !276
  br label %7, !dbg !277

7:                                                ; preds = %1
    #dbg_declare(ptr %6, !278, !DIExpression(), !282)
  call void @verification_loop_begin(), !dbg !282
  br label %8, !dbg !282

8:                                                ; preds = %12, %7
  call void @verification_spin_start(), !dbg !283
  %9 = call i32 @seqcount_rbegin(ptr noundef @g_seq_cnt), !dbg !286
  store i32 %9, ptr %5, align 4, !dbg !288
  %10 = load i32, ptr @g_cs_x, align 4, !dbg !289
  store i32 %10, ptr %3, align 4, !dbg !290
  %11 = load i32, ptr @g_cs_y, align 4, !dbg !291
  store i32 %11, ptr %4, align 4, !dbg !292
  br label %12, !dbg !293

12:                                               ; preds = %8
  %13 = load i32, ptr %5, align 4, !dbg !294
  %14 = call zeroext i1 @seqcount_rend(ptr noundef @g_seq_cnt, i32 noundef %13), !dbg !294
  %15 = xor i1 %14, true, !dbg !294
  %16 = zext i1 %15 to i8, !dbg !294
  store i8 %16, ptr %6, align 1, !dbg !294
  %17 = load i8, ptr %6, align 1, !dbg !294
  %18 = trunc i8 %17 to i1, !dbg !294
  %19 = xor i1 %18, true, !dbg !294
  %20 = zext i1 %19 to i32, !dbg !294
  call void @verification_spin_end(i32 noundef %20), !dbg !294
  %21 = load i8, ptr %6, align 1, !dbg !294
  %22 = trunc i8 %21 to i1, !dbg !294
  br i1 %22, label %8, label %23, !dbg !293, !llvm.loop !295

23:                                               ; preds = %12
  br label %24, !dbg !294

24:                                               ; preds = %23
  %25 = load i32, ptr %3, align 4, !dbg !296
  %26 = load i32, ptr %4, align 4, !dbg !296
  %27 = icmp eq i32 %25, %26, !dbg !296
  br i1 %27, label %28, label %29, !dbg !299

28:                                               ; preds = %24
  br label %30, !dbg !299

29:                                               ; preds = %24
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 40, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #5, !dbg !296
  unreachable, !dbg !296

30:                                               ; preds = %28
  %31 = load i32, ptr %5, align 4, !dbg !300
  %32 = lshr i32 %31, 1, !dbg !300
  %33 = load i32, ptr %3, align 4, !dbg !300
  %34 = icmp eq i32 %32, %33, !dbg !300
  br i1 %34, label %35, label %36, !dbg !303

35:                                               ; preds = %30
  br label %37, !dbg !303

36:                                               ; preds = %30
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 41, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #5, !dbg !300
  unreachable, !dbg !300

37:                                               ; preds = %35
  br label %38, !dbg !304

38:                                               ; preds = %37
  br label %39, !dbg !305

39:                                               ; preds = %38
  %40 = load i32, ptr %3, align 4, !dbg !307
  br label %41, !dbg !307

41:                                               ; preds = %39
  %42 = load i32, ptr %4, align 4, !dbg !309
  br label %43, !dbg !309

43:                                               ; preds = %41
  %44 = load i32, ptr %2, align 4, !dbg !311
  br label %45, !dbg !311

45:                                               ; preds = %43
  br label %46, !dbg !313

46:                                               ; preds = %45
  br label %47, !dbg !311

47:                                               ; preds = %46
  br label %48, !dbg !309

48:                                               ; preds = %47
  br label %49, !dbg !307

49:                                               ; preds = %48
  br label %50, !dbg !305

50:                                               ; preds = %49
  ret void, !dbg !315
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_loop_begin() #0 !dbg !316 {
  ret void, !dbg !318
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_start() #0 !dbg !319 {
  ret void, !dbg !320
}

; Function Attrs: noinline nounwind optnone
define internal i32 @seqcount_rbegin(ptr noundef %0) #0 !dbg !321 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !322, !DIExpression(), !323)
    #dbg_declare(ptr %3, !324, !DIExpression(), !325)
  %4 = load ptr, ptr %2, align 4, !dbg !326
  %5 = call i32 @vatomic32_read_acq(ptr noundef %4), !dbg !327
  %6 = and i32 %5, -2, !dbg !328
  store i32 %6, ptr %3, align 4, !dbg !325
  %7 = load i32, ptr %3, align 4, !dbg !329
  ret i32 %7, !dbg !330
}

; Function Attrs: noinline nounwind optnone
define internal zeroext i1 @seqcount_rend(ptr noundef %0, i32 noundef %1) #0 !dbg !331 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !334, !DIExpression(), !335)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !336, !DIExpression(), !337)
  call void @vatomic_fence_acq(), !dbg !338
  %5 = load ptr, ptr %3, align 4, !dbg !339
  %6 = call i32 @vatomic32_read_rlx(ptr noundef %5), !dbg !340
  %7 = load i32, ptr %4, align 4, !dbg !341
  %8 = icmp eq i32 %6, %7, !dbg !342
  ret i1 %8, !dbg !343
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_end(i32 noundef %0) #0 !dbg !344 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !347, !DIExpression(), !348)
  ret void, !dbg !349
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !350 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !356, !DIExpression(), !357)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !358, !srcloc !359
    #dbg_declare(ptr %3, !360, !DIExpression(), !361)
  %5 = load ptr, ptr %2, align 4, !dbg !362
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !363
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !364
  store i32 %7, ptr %4, align 4, !dbg !364
  %8 = load i32, ptr %4, align 4, !dbg !364
  store i32 %8, ptr %3, align 4, !dbg !361
  call void asm sideeffect "", "~{memory}"() #4, !dbg !365, !srcloc !366
  %9 = load i32, ptr %3, align 4, !dbg !367
  ret i32 %9, !dbg !368
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !369 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !373, !DIExpression(), !374)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !375, !DIExpression(), !376)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !377, !srcloc !378
  %6 = load ptr, ptr %3, align 4, !dbg !379
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !380
  %8 = load i32, ptr %4, align 4, !dbg !381
  store i32 %8, ptr %5, align 4, !dbg !382
  %9 = load i32, ptr %5, align 4, !dbg !382
  store atomic i32 %9, ptr %7 monotonic, align 4, !dbg !382
  call void asm sideeffect "", "~{memory}"() #4, !dbg !383, !srcloc !384
  ret void, !dbg !385
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic_fence_rel() #0 !dbg !386 {
  call void asm sideeffect "", "~{memory}"() #4, !dbg !387, !srcloc !388
  fence release, !dbg !389
  call void asm sideeffect "", "~{memory}"() #4, !dbg !390, !srcloc !391
  ret void, !dbg !392
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !393 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !394, !DIExpression(), !395)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !396, !DIExpression(), !397)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !398, !srcloc !399
  %6 = load ptr, ptr %3, align 4, !dbg !400
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !401
  %8 = load i32, ptr %4, align 4, !dbg !402
  store i32 %8, ptr %5, align 4, !dbg !403
  %9 = load i32, ptr %5, align 4, !dbg !403
  store atomic i32 %9, ptr %7 release, align 4, !dbg !403
  call void asm sideeffect "", "~{memory}"() #4, !dbg !404, !srcloc !405
  ret void, !dbg !406
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !407 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !408, !DIExpression(), !409)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !410, !srcloc !411
    #dbg_declare(ptr %3, !412, !DIExpression(), !413)
  %5 = load ptr, ptr %2, align 4, !dbg !414
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !415
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !416
  store i32 %7, ptr %4, align 4, !dbg !416
  %8 = load i32, ptr %4, align 4, !dbg !416
  store i32 %8, ptr %3, align 4, !dbg !413
  call void asm sideeffect "", "~{memory}"() #4, !dbg !417, !srcloc !418
  %9 = load i32, ptr %3, align 4, !dbg !419
  ret i32 %9, !dbg !420
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic_fence_acq() #0 !dbg !421 {
  call void asm sideeffect "", "~{memory}"() #4, !dbg !422, !srcloc !423
  fence acquire, !dbg !424
  call void asm sideeffect "", "~{memory}"() #4, !dbg !425, !srcloc !426
  ret void, !dbg !427
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { nounwind }
attributes #5 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!51, !52, !53, !54, !55, !56, !57}
!llvm.ident = !{!58}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_seq_cnt", scope: !2, file: !19, line: 13, type: !44, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !16, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/seqcount.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "4695b5f150ea5bdda565b37220ea83a6")
!4 = !{!5, !6, !13}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 43, baseType: !8)
!7 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !9, line: 26, baseType: !10)
!9 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !11, line: 42, baseType: !12)
!11 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!12 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 45, baseType: !14)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !15, line: 85, baseType: !12)
!15 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!16 = !{!17, !24, !29, !35, !0, !40, !42}
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !19, line: 40, type: !20, isLocal: true, isDefinition: true)
!19 = !DIFile(filename: "libvsync/test/spinlock/seqcount.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "4695b5f150ea5bdda565b37220ea83a6")
!20 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 56, elements: !22)
!21 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!22 = !{!23}
!23 = !DISubrange(count: 7)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !19, line: 40, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 312, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 39)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !19, line: 40, type: !31, isLocal: true, isDefinition: true)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 208, elements: !33)
!32 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !21)
!33 = !{!34}
!34 = !DISubrange(count: 26)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(scope: null, file: !19, line: 41, type: !37, isLocal: true, isDefinition: true)
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 112, elements: !38)
!38 = !{!39}
!39 = !DISubrange(count: 14)
!40 = !DIGlobalVariableExpression(var: !41, expr: !DIExpression())
!41 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !19, line: 14, type: !6, isLocal: false, isDefinition: true)
!42 = !DIGlobalVariableExpression(var: !43, expr: !DIExpression())
!43 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !19, line: 14, type: !6, isLocal: false, isDefinition: true)
!44 = !DIDerivedType(tag: DW_TAG_typedef, name: "seqcount_t", file: !45, line: 28, baseType: !46)
!45 = !DIFile(filename: "libvsync/include/vsync/spinlock/seqcount.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "027a2fa2e7c02d9f480808800393fa53")
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !47, line: 35, baseType: !48)
!47 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!48 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !47, line: 33, size: 32, align: 32, elements: !49)
!49 = !{!50}
!50 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !48, file: !47, line: 34, baseType: !6, size: 32)
!51 = !{i32 7, !"Dwarf Version", i32 5}
!52 = !{i32 2, !"Debug Info Version", i32 3}
!53 = !{i32 1, !"wchar_size", i32 4}
!54 = !{i32 1, !"min_enum_size", i32 4}
!55 = !{i32 8, !"PIC Level", i32 2}
!56 = !{i32 7, !"PIE Level", i32 2}
!57 = !{i32 7, !"frame-pointer", i32 2}
!58 = !{!"Debian clang version 19.1.7 (3+b1)"}
!59 = distinct !DISubprogram(name: "init", scope: !60, file: !60, line: 59, type: !61, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!60 = !DIFile(filename: "libvsync/test/include/test/boilerplate/reader_writer.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "90c8963b4d7f6f3d010798e5c37e672f")
!61 = !DISubroutineType(types: !62)
!62 = !{null}
!63 = !DILocation(line: 61, column: 1, scope: !59)
!64 = distinct !DISubprogram(name: "post", scope: !60, file: !60, line: 68, type: !61, scopeLine: 69, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!65 = !DILocation(line: 70, column: 1, scope: !64)
!66 = distinct !DISubprogram(name: "fini", scope: !60, file: !60, line: 77, type: !61, scopeLine: 78, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!67 = !DILocation(line: 79, column: 1, scope: !66)
!68 = distinct !DISubprogram(name: "check", scope: !60, file: !60, line: 86, type: !61, scopeLine: 87, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!69 = !DILocation(line: 88, column: 1, scope: !68)
!70 = distinct !DISubprogram(name: "writer_acquire", scope: !60, file: !60, line: 90, type: !71, scopeLine: 91, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !73)
!71 = !DISubroutineType(types: !72)
!72 = !{null, !6}
!73 = !{}
!74 = !DILocalVariable(name: "tid", arg: 1, scope: !70, file: !60, line: 90, type: !6)
!75 = !DILocation(line: 90, column: 26, scope: !70)
!76 = !DILocation(line: 92, column: 5, scope: !70)
!77 = !DILocation(line: 92, column: 5, scope: !78)
!78 = distinct !DILexicalBlock(scope: !70, file: !60, line: 92, column: 5)
!79 = !DILocation(line: 92, column: 5, scope: !80)
!80 = distinct !DILexicalBlock(scope: !78, file: !60, line: 92, column: 5)
!81 = !DILocation(line: 92, column: 5, scope: !82)
!82 = distinct !DILexicalBlock(scope: !80, file: !60, line: 92, column: 5)
!83 = !DILocation(line: 93, column: 1, scope: !70)
!84 = distinct !DISubprogram(name: "writer_release", scope: !60, file: !60, line: 95, type: !71, scopeLine: 96, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !73)
!85 = !DILocalVariable(name: "tid", arg: 1, scope: !84, file: !60, line: 95, type: !6)
!86 = !DILocation(line: 95, column: 26, scope: !84)
!87 = !DILocation(line: 97, column: 5, scope: !84)
!88 = !DILocation(line: 97, column: 5, scope: !89)
!89 = distinct !DILexicalBlock(scope: !84, file: !60, line: 97, column: 5)
!90 = !DILocation(line: 97, column: 5, scope: !91)
!91 = distinct !DILexicalBlock(scope: !89, file: !60, line: 97, column: 5)
!92 = !DILocation(line: 97, column: 5, scope: !93)
!93 = distinct !DILexicalBlock(scope: !91, file: !60, line: 97, column: 5)
!94 = !DILocation(line: 98, column: 1, scope: !84)
!95 = distinct !DISubprogram(name: "reader_acquire", scope: !60, file: !60, line: 100, type: !71, scopeLine: 101, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !73)
!96 = !DILocalVariable(name: "tid", arg: 1, scope: !95, file: !60, line: 100, type: !6)
!97 = !DILocation(line: 100, column: 26, scope: !95)
!98 = !DILocation(line: 102, column: 5, scope: !95)
!99 = !DILocation(line: 102, column: 5, scope: !100)
!100 = distinct !DILexicalBlock(scope: !95, file: !60, line: 102, column: 5)
!101 = !DILocation(line: 102, column: 5, scope: !102)
!102 = distinct !DILexicalBlock(scope: !100, file: !60, line: 102, column: 5)
!103 = !DILocation(line: 102, column: 5, scope: !104)
!104 = distinct !DILexicalBlock(scope: !102, file: !60, line: 102, column: 5)
!105 = !DILocation(line: 103, column: 1, scope: !95)
!106 = distinct !DISubprogram(name: "reader_release", scope: !60, file: !60, line: 105, type: !71, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !73)
!107 = !DILocalVariable(name: "tid", arg: 1, scope: !106, file: !60, line: 105, type: !6)
!108 = !DILocation(line: 105, column: 26, scope: !106)
!109 = !DILocation(line: 107, column: 5, scope: !106)
!110 = !DILocation(line: 107, column: 5, scope: !111)
!111 = distinct !DILexicalBlock(scope: !106, file: !60, line: 107, column: 5)
!112 = !DILocation(line: 107, column: 5, scope: !113)
!113 = distinct !DILexicalBlock(scope: !111, file: !60, line: 107, column: 5)
!114 = !DILocation(line: 107, column: 5, scope: !115)
!115 = distinct !DILexicalBlock(scope: !113, file: !60, line: 107, column: 5)
!116 = !DILocation(line: 108, column: 1, scope: !106)
!117 = distinct !DISubprogram(name: "main", scope: !60, file: !60, line: 162, type: !118, scopeLine: 163, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !73)
!118 = !DISubroutineType(types: !119)
!119 = !{!120}
!120 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!121 = !DILocalVariable(name: "t", scope: !117, file: !60, line: 164, type: !122)
!122 = !DICompositeType(tag: DW_TAG_array_type, baseType: !123, size: 96, elements: !126)
!123 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !124, line: 27, baseType: !125)
!124 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!125 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!126 = !{!127}
!127 = !DISubrange(count: 3)
!128 = !DILocation(line: 164, column: 15, scope: !117)
!129 = !DILocation(line: 171, column: 5, scope: !117)
!130 = !DILocalVariable(name: "i", scope: !131, file: !60, line: 173, type: !13)
!131 = distinct !DILexicalBlock(scope: !117, file: !60, line: 173, column: 5)
!132 = !DILocation(line: 173, column: 21, scope: !131)
!133 = !DILocation(line: 173, column: 10, scope: !131)
!134 = !DILocation(line: 173, column: 28, scope: !135)
!135 = distinct !DILexicalBlock(scope: !131, file: !60, line: 173, column: 5)
!136 = !DILocation(line: 173, column: 30, scope: !135)
!137 = !DILocation(line: 173, column: 5, scope: !131)
!138 = !DILocation(line: 174, column: 33, scope: !139)
!139 = distinct !DILexicalBlock(scope: !135, file: !60, line: 173, column: 47)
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
!150 = !DILocalVariable(name: "i", scope: !151, file: !60, line: 177, type: !13)
!151 = distinct !DILexicalBlock(scope: !117, file: !60, line: 177, column: 5)
!152 = !DILocation(line: 177, column: 21, scope: !151)
!153 = !DILocation(line: 177, column: 10, scope: !151)
!154 = !DILocation(line: 177, column: 35, scope: !155)
!155 = distinct !DILexicalBlock(scope: !151, file: !60, line: 177, column: 5)
!156 = !DILocation(line: 177, column: 37, scope: !155)
!157 = !DILocation(line: 177, column: 5, scope: !151)
!158 = !DILocation(line: 178, column: 33, scope: !159)
!159 = distinct !DILexicalBlock(scope: !155, file: !60, line: 177, column: 54)
!160 = !DILocation(line: 178, column: 31, scope: !159)
!161 = !DILocation(line: 178, column: 56, scope: !159)
!162 = !DILocation(line: 178, column: 48, scope: !159)
!163 = !DILocation(line: 178, column: 15, scope: !159)
!164 = !DILocation(line: 179, column: 5, scope: !159)
!165 = !DILocation(line: 177, column: 50, scope: !155)
!166 = !DILocation(line: 177, column: 5, scope: !155)
!167 = distinct !{!167, !157, !168, !149}
!168 = !DILocation(line: 179, column: 5, scope: !151)
!169 = !DILocation(line: 181, column: 5, scope: !117)
!170 = !DILocalVariable(name: "i", scope: !171, file: !60, line: 183, type: !13)
!171 = distinct !DILexicalBlock(scope: !117, file: !60, line: 183, column: 5)
!172 = !DILocation(line: 183, column: 21, scope: !171)
!173 = !DILocation(line: 183, column: 10, scope: !171)
!174 = !DILocation(line: 183, column: 28, scope: !175)
!175 = distinct !DILexicalBlock(scope: !171, file: !60, line: 183, column: 5)
!176 = !DILocation(line: 183, column: 30, scope: !175)
!177 = !DILocation(line: 183, column: 5, scope: !171)
!178 = !DILocation(line: 184, column: 30, scope: !179)
!179 = distinct !DILexicalBlock(scope: !175, file: !60, line: 183, column: 47)
!180 = !DILocation(line: 184, column: 28, scope: !179)
!181 = !DILocation(line: 184, column: 15, scope: !179)
!182 = !DILocation(line: 185, column: 5, scope: !179)
!183 = !DILocation(line: 183, column: 43, scope: !175)
!184 = !DILocation(line: 183, column: 5, scope: !175)
!185 = distinct !{!185, !177, !186, !149}
!186 = !DILocation(line: 185, column: 5, scope: !171)
!187 = !DILocation(line: 192, column: 5, scope: !117)
!188 = !DILocation(line: 193, column: 5, scope: !117)
!189 = !DILocation(line: 195, column: 5, scope: !117)
!190 = distinct !DISubprogram(name: "writer", scope: !60, file: !60, line: 141, type: !191, scopeLine: 142, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !73)
!191 = !DISubroutineType(types: !192)
!192 = !{!5, !5}
!193 = !DILocalVariable(name: "arg", arg: 1, scope: !190, file: !60, line: 141, type: !5)
!194 = !DILocation(line: 141, column: 14, scope: !190)
!195 = !DILocalVariable(name: "tid", scope: !190, file: !60, line: 143, type: !6)
!196 = !DILocation(line: 143, column: 15, scope: !190)
!197 = !DILocation(line: 143, column: 44, scope: !190)
!198 = !DILocation(line: 143, column: 32, scope: !190)
!199 = !DILocation(line: 144, column: 20, scope: !190)
!200 = !DILocation(line: 144, column: 5, scope: !190)
!201 = !DILocation(line: 145, column: 15, scope: !190)
!202 = !DILocation(line: 145, column: 5, scope: !190)
!203 = !DILocation(line: 146, column: 20, scope: !190)
!204 = !DILocation(line: 146, column: 5, scope: !190)
!205 = !DILocation(line: 147, column: 5, scope: !190)
!206 = distinct !DISubprogram(name: "reader", scope: !60, file: !60, line: 151, type: !191, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !73)
!207 = !DILocalVariable(name: "arg", arg: 1, scope: !206, file: !60, line: 151, type: !5)
!208 = !DILocation(line: 151, column: 14, scope: !206)
!209 = !DILocalVariable(name: "tid", scope: !206, file: !60, line: 153, type: !6)
!210 = !DILocation(line: 153, column: 15, scope: !206)
!211 = !DILocation(line: 153, column: 44, scope: !206)
!212 = !DILocation(line: 153, column: 32, scope: !206)
!213 = !DILocation(line: 154, column: 20, scope: !206)
!214 = !DILocation(line: 154, column: 5, scope: !206)
!215 = !DILocation(line: 155, column: 15, scope: !206)
!216 = !DILocation(line: 155, column: 5, scope: !206)
!217 = !DILocation(line: 156, column: 20, scope: !206)
!218 = !DILocation(line: 156, column: 5, scope: !206)
!219 = !DILocation(line: 158, column: 5, scope: !206)
!220 = distinct !DISubprogram(name: "writer_cs", scope: !19, file: !19, line: 17, type: !71, scopeLine: 18, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !73)
!221 = !DILocalVariable(name: "tid", arg: 1, scope: !220, file: !19, line: 17, type: !6)
!222 = !DILocation(line: 17, column: 21, scope: !220)
!223 = !DILocation(line: 19, column: 5, scope: !220)
!224 = !DILocation(line: 19, column: 5, scope: !225)
!225 = distinct !DILexicalBlock(scope: !220, file: !19, line: 19, column: 5)
!226 = !DILocation(line: 19, column: 5, scope: !227)
!227 = distinct !DILexicalBlock(scope: !225, file: !19, line: 19, column: 5)
!228 = !DILocation(line: 19, column: 5, scope: !229)
!229 = distinct !DILexicalBlock(scope: !227, file: !19, line: 19, column: 5)
!230 = !DILocalVariable(name: "s", scope: !220, file: !19, line: 20, type: !231)
!231 = !DIDerivedType(tag: DW_TAG_typedef, name: "seqvalue_t", file: !45, line: 29, baseType: !6)
!232 = !DILocation(line: 20, column: 16, scope: !220)
!233 = !DILocation(line: 20, column: 20, scope: !220)
!234 = !DILocation(line: 21, column: 11, scope: !220)
!235 = !DILocation(line: 22, column: 11, scope: !220)
!236 = !DILocation(line: 23, column: 31, scope: !220)
!237 = !DILocation(line: 23, column: 5, scope: !220)
!238 = !DILocation(line: 24, column: 1, scope: !220)
!239 = distinct !DISubprogram(name: "seqcount_wbegin", scope: !45, file: !45, line: 61, type: !240, scopeLine: 62, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !73)
!240 = !DISubroutineType(types: !241)
!241 = !{!231, !242}
!242 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !44, size: 32)
!243 = !DILocalVariable(name: "sc", arg: 1, scope: !239, file: !45, line: 61, type: !242)
!244 = !DILocation(line: 61, column: 29, scope: !239)
!245 = !DILocalVariable(name: "s", scope: !239, file: !45, line: 63, type: !231)
!246 = !DILocation(line: 63, column: 16, scope: !239)
!247 = !DILocation(line: 63, column: 39, scope: !239)
!248 = !DILocation(line: 63, column: 20, scope: !239)
!249 = !DILocation(line: 64, column: 25, scope: !239)
!250 = !DILocation(line: 64, column: 29, scope: !239)
!251 = !DILocation(line: 64, column: 31, scope: !239)
!252 = !DILocation(line: 64, column: 5, scope: !239)
!253 = !DILocation(line: 65, column: 5, scope: !239)
!254 = !DILocation(line: 66, column: 12, scope: !239)
!255 = !DILocation(line: 66, column: 5, scope: !239)
!256 = distinct !DISubprogram(name: "seqcount_wend", scope: !45, file: !45, line: 75, type: !257, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !73)
!257 = !DISubroutineType(types: !258)
!258 = !{null, !242, !231}
!259 = !DILocalVariable(name: "sc", arg: 1, scope: !256, file: !45, line: 75, type: !242)
!260 = !DILocation(line: 75, column: 27, scope: !256)
!261 = !DILocalVariable(name: "s", arg: 2, scope: !256, file: !45, line: 75, type: !231)
!262 = !DILocation(line: 75, column: 42, scope: !256)
!263 = !DILocation(line: 77, column: 25, scope: !256)
!264 = !DILocation(line: 77, column: 29, scope: !256)
!265 = !DILocation(line: 77, column: 31, scope: !256)
!266 = !DILocation(line: 77, column: 5, scope: !256)
!267 = !DILocation(line: 78, column: 1, scope: !256)
!268 = distinct !DISubprogram(name: "reader_cs", scope: !19, file: !19, line: 27, type: !71, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !73)
!269 = !DILocalVariable(name: "tid", arg: 1, scope: !268, file: !19, line: 27, type: !6)
!270 = !DILocation(line: 27, column: 21, scope: !268)
!271 = !DILocalVariable(name: "a", scope: !268, file: !19, line: 29, type: !6)
!272 = !DILocation(line: 29, column: 15, scope: !268)
!273 = !DILocalVariable(name: "b", scope: !268, file: !19, line: 30, type: !6)
!274 = !DILocation(line: 30, column: 15, scope: !268)
!275 = !DILocalVariable(name: "s", scope: !268, file: !19, line: 31, type: !231)
!276 = !DILocation(line: 31, column: 16, scope: !268)
!277 = !DILocation(line: 33, column: 5, scope: !268)
!278 = !DILocalVariable(name: "__tmp", scope: !279, file: !19, line: 33, type: !280)
!279 = distinct !DILexicalBlock(scope: !268, file: !19, line: 33, column: 5)
!280 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !7, line: 52, baseType: !281)
!281 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!282 = !DILocation(line: 33, column: 5, scope: !279)
!283 = !DILocation(line: 33, column: 5, scope: !284)
!284 = distinct !DILexicalBlock(scope: !285, file: !19, line: 33, column: 5)
!285 = distinct !DILexicalBlock(scope: !279, file: !19, line: 33, column: 5)
!286 = !DILocation(line: 34, column: 13, scope: !287)
!287 = distinct !DILexicalBlock(scope: !285, file: !19, line: 33, column: 14)
!288 = !DILocation(line: 34, column: 11, scope: !287)
!289 = !DILocation(line: 35, column: 13, scope: !287)
!290 = !DILocation(line: 35, column: 11, scope: !287)
!291 = !DILocation(line: 36, column: 13, scope: !287)
!292 = !DILocation(line: 36, column: 11, scope: !287)
!293 = !DILocation(line: 38, column: 5, scope: !285)
!294 = !DILocation(line: 38, column: 5, scope: !279)
!295 = distinct !{!295, !282, !294, !149}
!296 = !DILocation(line: 40, column: 5, scope: !297)
!297 = distinct !DILexicalBlock(scope: !298, file: !19, line: 40, column: 5)
!298 = distinct !DILexicalBlock(scope: !268, file: !19, line: 40, column: 5)
!299 = !DILocation(line: 40, column: 5, scope: !298)
!300 = !DILocation(line: 41, column: 5, scope: !301)
!301 = distinct !DILexicalBlock(scope: !302, file: !19, line: 41, column: 5)
!302 = distinct !DILexicalBlock(scope: !268, file: !19, line: 41, column: 5)
!303 = !DILocation(line: 41, column: 5, scope: !302)
!304 = !DILocation(line: 43, column: 5, scope: !268)
!305 = !DILocation(line: 43, column: 5, scope: !306)
!306 = distinct !DILexicalBlock(scope: !268, file: !19, line: 43, column: 5)
!307 = !DILocation(line: 43, column: 5, scope: !308)
!308 = distinct !DILexicalBlock(scope: !306, file: !19, line: 43, column: 5)
!309 = !DILocation(line: 43, column: 5, scope: !310)
!310 = distinct !DILexicalBlock(scope: !308, file: !19, line: 43, column: 5)
!311 = !DILocation(line: 43, column: 5, scope: !312)
!312 = distinct !DILexicalBlock(scope: !310, file: !19, line: 43, column: 5)
!313 = !DILocation(line: 43, column: 5, scope: !314)
!314 = distinct !DILexicalBlock(scope: !312, file: !19, line: 43, column: 5)
!315 = !DILocation(line: 44, column: 1, scope: !268)
!316 = distinct !DISubprogram(name: "verification_loop_begin", scope: !317, file: !317, line: 160, type: !61, scopeLine: 161, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!317 = !DIFile(filename: "libvsync/vatomic/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "8acc7bed9ebbe74ee03a85269867f499")
!318 = !DILocation(line: 163, column: 1, scope: !316)
!319 = distinct !DISubprogram(name: "verification_spin_start", scope: !317, file: !317, line: 165, type: !61, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!320 = !DILocation(line: 168, column: 1, scope: !319)
!321 = distinct !DISubprogram(name: "seqcount_rbegin", scope: !45, file: !45, line: 88, type: !240, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !73)
!322 = !DILocalVariable(name: "sc", arg: 1, scope: !321, file: !45, line: 88, type: !242)
!323 = !DILocation(line: 88, column: 29, scope: !321)
!324 = !DILocalVariable(name: "s", scope: !321, file: !45, line: 90, type: !231)
!325 = !DILocation(line: 90, column: 16, scope: !321)
!326 = !DILocation(line: 90, column: 39, scope: !321)
!327 = !DILocation(line: 90, column: 20, scope: !321)
!328 = !DILocation(line: 90, column: 43, scope: !321)
!329 = !DILocation(line: 91, column: 12, scope: !321)
!330 = !DILocation(line: 91, column: 5, scope: !321)
!331 = distinct !DISubprogram(name: "seqcount_rend", scope: !45, file: !45, line: 103, type: !332, scopeLine: 104, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !73)
!332 = !DISubroutineType(types: !333)
!333 = !{!280, !242, !231}
!334 = !DILocalVariable(name: "sc", arg: 1, scope: !331, file: !45, line: 103, type: !242)
!335 = !DILocation(line: 103, column: 27, scope: !331)
!336 = !DILocalVariable(name: "s", arg: 2, scope: !331, file: !45, line: 103, type: !231)
!337 = !DILocation(line: 103, column: 42, scope: !331)
!338 = !DILocation(line: 105, column: 5, scope: !331)
!339 = !DILocation(line: 106, column: 31, scope: !331)
!340 = !DILocation(line: 106, column: 12, scope: !331)
!341 = !DILocation(line: 106, column: 38, scope: !331)
!342 = !DILocation(line: 106, column: 35, scope: !331)
!343 = !DILocation(line: 106, column: 5, scope: !331)
!344 = distinct !DISubprogram(name: "verification_spin_end", scope: !317, file: !317, line: 170, type: !345, scopeLine: 171, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !73)
!345 = !DISubroutineType(types: !346)
!346 = !{null, !120}
!347 = !DILocalVariable(name: "v", arg: 1, scope: !344, file: !317, line: 170, type: !120)
!348 = !DILocation(line: 170, column: 27, scope: !344)
!349 = !DILocation(line: 173, column: 1, scope: !344)
!350 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !351, file: !351, line: 193, type: !352, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !73)
!351 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0c3ec6df2f26018f35fe6ca81ab8f3c9")
!352 = !DISubroutineType(types: !353)
!353 = !{!6, !354}
!354 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !355, size: 32)
!355 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !46)
!356 = !DILocalVariable(name: "a", arg: 1, scope: !350, file: !351, line: 193, type: !354)
!357 = !DILocation(line: 193, column: 39, scope: !350)
!358 = !DILocation(line: 195, column: 5, scope: !350)
!359 = !{i64 2147945452}
!360 = !DILocalVariable(name: "tmp", scope: !350, file: !351, line: 196, type: !6)
!361 = !DILocation(line: 196, column: 15, scope: !350)
!362 = !DILocation(line: 196, column: 49, scope: !350)
!363 = !DILocation(line: 196, column: 52, scope: !350)
!364 = !DILocation(line: 196, column: 32, scope: !350)
!365 = !DILocation(line: 197, column: 5, scope: !350)
!366 = !{i64 2147945492}
!367 = !DILocation(line: 198, column: 12, scope: !350)
!368 = !DILocation(line: 198, column: 5, scope: !350)
!369 = distinct !DISubprogram(name: "vatomic32_write_rlx", scope: !351, file: !351, line: 441, type: !370, scopeLine: 442, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !73)
!370 = !DISubroutineType(types: !371)
!371 = !{null, !372, !6}
!372 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 32)
!373 = !DILocalVariable(name: "a", arg: 1, scope: !369, file: !351, line: 441, type: !372)
!374 = !DILocation(line: 441, column: 34, scope: !369)
!375 = !DILocalVariable(name: "v", arg: 2, scope: !369, file: !351, line: 441, type: !6)
!376 = !DILocation(line: 441, column: 47, scope: !369)
!377 = !DILocation(line: 443, column: 5, scope: !369)
!378 = !{i64 2147946856}
!379 = !DILocation(line: 444, column: 23, scope: !369)
!380 = !DILocation(line: 444, column: 26, scope: !369)
!381 = !DILocation(line: 444, column: 30, scope: !369)
!382 = !DILocation(line: 444, column: 5, scope: !369)
!383 = !DILocation(line: 445, column: 5, scope: !369)
!384 = !{i64 2147946896}
!385 = !DILocation(line: 446, column: 1, scope: !369)
!386 = distinct !DISubprogram(name: "vatomic_fence_rel", scope: !351, file: !351, line: 49, type: !61, scopeLine: 50, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!387 = !DILocation(line: 51, column: 5, scope: !386)
!388 = !{i64 2147944748}
!389 = !DILocation(line: 53, column: 5, scope: !386)
!390 = !DILocation(line: 55, column: 5, scope: !386)
!391 = !{i64 2147944788}
!392 = !DILocation(line: 56, column: 1, scope: !386)
!393 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !351, file: !351, line: 428, type: !370, scopeLine: 429, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !73)
!394 = !DILocalVariable(name: "a", arg: 1, scope: !393, file: !351, line: 428, type: !372)
!395 = !DILocation(line: 428, column: 34, scope: !393)
!396 = !DILocalVariable(name: "v", arg: 2, scope: !393, file: !351, line: 428, type: !6)
!397 = !DILocation(line: 428, column: 47, scope: !393)
!398 = !DILocation(line: 430, column: 5, scope: !393)
!399 = !{i64 2147946778}
!400 = !DILocation(line: 431, column: 23, scope: !393)
!401 = !DILocation(line: 431, column: 26, scope: !393)
!402 = !DILocation(line: 431, column: 30, scope: !393)
!403 = !DILocation(line: 431, column: 5, scope: !393)
!404 = !DILocation(line: 432, column: 5, scope: !393)
!405 = !{i64 2147946818}
!406 = !DILocation(line: 433, column: 1, scope: !393)
!407 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !351, file: !351, line: 179, type: !352, scopeLine: 180, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !73)
!408 = !DILocalVariable(name: "a", arg: 1, scope: !407, file: !351, line: 179, type: !354)
!409 = !DILocation(line: 179, column: 39, scope: !407)
!410 = !DILocation(line: 181, column: 5, scope: !407)
!411 = !{i64 2147945374}
!412 = !DILocalVariable(name: "tmp", scope: !407, file: !351, line: 182, type: !6)
!413 = !DILocation(line: 182, column: 15, scope: !407)
!414 = !DILocation(line: 182, column: 49, scope: !407)
!415 = !DILocation(line: 182, column: 52, scope: !407)
!416 = !DILocation(line: 182, column: 32, scope: !407)
!417 = !DILocation(line: 183, column: 5, scope: !407)
!418 = !{i64 2147945414}
!419 = !DILocation(line: 184, column: 12, scope: !407)
!420 = !DILocation(line: 184, column: 5, scope: !407)
!421 = distinct !DISubprogram(name: "vatomic_fence_acq", scope: !351, file: !351, line: 34, type: !61, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!422 = !DILocation(line: 36, column: 5, scope: !421)
!423 = !{i64 2147944670}
!424 = !DILocation(line: 38, column: 5, scope: !421)
!425 = !DILocation(line: 40, column: 5, scope: !421)
!426 = !{i64 2147944710}
!427 = !DILocation(line: 41, column: 1, scope: !421)
