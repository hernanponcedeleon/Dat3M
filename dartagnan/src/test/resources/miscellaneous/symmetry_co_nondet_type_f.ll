; ModuleID = 'benchmarks/miscellaneous/symmetry_co_nondet_type_f.c'
source_filename = "benchmarks/miscellaneous/symmetry_co_nondet_type_f.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

@x = global i32 0, align 4, !dbg !0
@__func__.main = private unnamed_addr constant [5 x i8] c"main\00", align 1, !dbg !7
@.str = private unnamed_addr constant [28 x i8] c"symmetry_co_nondet_type_f.c\00", align 1, !dbg !14
@.str.1 = private unnamed_addr constant [9 x i8] c"x <= 255\00", align 1, !dbg !19

; Function Attrs: noinline nounwind ssp uwtable(sync)
define ptr @wide(ptr noundef %0) #0 !dbg !35 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !39, !DIExpression(), !40)
  %3 = call i32 @__VERIFIER_nondet_uint(), !dbg !41
  store atomic i32 %3, ptr @x seq_cst, align 4, !dbg !42
  ret ptr null, !dbg !43
}

declare i32 @__VERIFIER_nondet_uint() #1

; Function Attrs: noinline nounwind ssp uwtable(sync)
define ptr @narrow(ptr noundef %0) #0 !dbg !44 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !45, !DIExpression(), !46)
  %3 = call zeroext i8 @__VERIFIER_nondet_uchar(), !dbg !47
  %4 = zext i8 %3 to i32, !dbg !47
  store atomic i32 %4, ptr @x seq_cst, align 4, !dbg !48
  ret ptr null, !dbg !49
}

declare zeroext i8 @__VERIFIER_nondet_uchar() #1

; Function Attrs: noinline nounwind ssp uwtable(sync)
define i32 @main() #0 !dbg !50 {
  %1 = alloca i32, align 4
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !54, !DIExpression(), !78)
    #dbg_declare(ptr %3, !79, !DIExpression(), !80)
  %4 = call i32 @pthread_create(ptr noundef %2, ptr noundef null, ptr noundef @wide, ptr noundef null), !dbg !81
  %5 = call i32 @pthread_create(ptr noundef %3, ptr noundef null, ptr noundef @narrow, ptr noundef null), !dbg !82
  %6 = load ptr, ptr %2, align 8, !dbg !83
  %7 = call i32 @"\01_pthread_join"(ptr noundef %6, ptr noundef null), !dbg !84
  %8 = load ptr, ptr %3, align 8, !dbg !85
  %9 = call i32 @"\01_pthread_join"(ptr noundef %8, ptr noundef null), !dbg !86
  %10 = load atomic i32, ptr @x seq_cst, align 4, !dbg !87
  %11 = icmp ule i32 %10, 255, !dbg !88
  %12 = xor i1 %11, true, !dbg !89
  %13 = zext i1 %12 to i32, !dbg !89
  %14 = sext i32 %13 to i64, !dbg !89
  %15 = icmp ne i64 %14, 0, !dbg !89
  br i1 %15, label %16, label %18, !dbg !89

16:                                               ; preds = %0
  call void @__assert_rtn(ptr noundef @__func__.main, ptr noundef @.str, i32 noundef 38, ptr noundef @.str.1) #3, !dbg !89
  unreachable, !dbg !89

17:                                               ; No predecessors!
  br label %19, !dbg !89

18:                                               ; preds = %0
  br label %19, !dbg !89

19:                                               ; preds = %18, %17
  ret i32 0, !dbg !90
}

declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #1

declare i32 @"\01_pthread_join"(ptr noundef, ptr noundef) #1

; Function Attrs: cold noreturn
declare void @__assert_rtn(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #2

attributes #0 = { noinline nounwind ssp uwtable(sync) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #1 = { "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #2 = { cold noreturn "disable-tail-calls"="true" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #3 = { cold noreturn }

!llvm.module.flags = !{!28, !29, !30, !31, !32, !33}
!llvm.dbg.cu = !{!2}
!llvm.ident = !{!34}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "x", scope: !2, file: !3, line: 16, type: !24, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Homebrew clang version 23.1.0", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !6, splitDebugInlining: false, nameTableKind: Apple, sysroot: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk", sdk: "MacOSX26.sdk")
!3 = !DIFile(filename: "benchmarks/miscellaneous/symmetry_co_nondet_type_f.c", directory: "/Users/hponcedeleon/git/Dat3M", checksumkind: CSK_MD5, checksum: "9ebae442a1a8b4c07729f6bf44698a8b")
!4 = !{!5}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !{!7, !14, !19, !0}
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !3, line: 38, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 40, elements: !12)
!10 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !11)
!11 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!12 = !{!13}
!13 = !DISubrange(count: 5)
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression())
!15 = distinct !DIGlobalVariable(scope: null, file: !3, line: 38, type: !16, isLocal: true, isDefinition: true)
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 224, elements: !17)
!17 = !{!18}
!18 = !DISubrange(count: 28)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(scope: null, file: !3, line: 38, type: !21, isLocal: true, isDefinition: true)
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 72, elements: !22)
!22 = !{!23}
!23 = !DISubrange(count: 9)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "atomic_uint", file: !25, line: 105, baseType: !26)
!25 = !DIFile(filename: "/opt/homebrew/Cellar/llvm/23.1.0/lib/clang/23/include/stdatomic.h", directory: "", checksumkind: CSK_MD5, checksum: "f17199a988fe91afffaf0f943ef87096")
!26 = !DIDerivedType(tag: DW_TAG_atomic_type, baseType: !27)
!27 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!28 = !{i32 2, !"SDK Version", [2 x i32] [i32 26, i32 5]}
!29 = !{i32 7, !"Dwarf Version", i32 5}
!30 = !{i32 2, !"Debug Info Version", i32 3}
!31 = !{i32 8, !"PIC Level", i32 2}
!32 = !{i32 7, !"uwtable", i32 1}
!33 = !{i32 7, !"frame-pointer", i32 4}
!34 = !{!"Homebrew clang version 23.1.0"}
!35 = distinct !DISubprogram(name: "wide", scope: !3, file: !3, line: 18, type: !36, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !38)
!36 = !DISubroutineType(types: !37)
!37 = !{!5, !5}
!38 = !{}
!39 = !DILocalVariable(name: "arg", arg: 1, scope: !35, file: !3, line: 18, type: !5)
!40 = !DILocation(line: 18, column: 18, scope: !35)
!41 = !DILocation(line: 20, column: 9, scope: !35)
!42 = !DILocation(line: 20, column: 7, scope: !35)
!43 = !DILocation(line: 21, column: 5, scope: !35)
!44 = distinct !DISubprogram(name: "narrow", scope: !3, file: !3, line: 24, type: !36, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !38)
!45 = !DILocalVariable(name: "arg", arg: 1, scope: !44, file: !3, line: 24, type: !5)
!46 = !DILocation(line: 24, column: 20, scope: !44)
!47 = !DILocation(line: 26, column: 9, scope: !44)
!48 = !DILocation(line: 26, column: 7, scope: !44)
!49 = !DILocation(line: 27, column: 5, scope: !44)
!50 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 30, type: !51, scopeLine: 31, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !38)
!51 = !DISubroutineType(types: !52)
!52 = !{!53}
!53 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!54 = !DILocalVariable(name: "t1", scope: !50, file: !3, line: 32, type: !55)
!55 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !56, line: 31, baseType: !57)
!56 = !DIFile(filename: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk/usr/include/sys/_pthread/_pthread_t.h", directory: "", checksumkind: CSK_MD5, checksum: "086fc6d7dc3c67fdb87e7376555dcfd7")
!57 = !DIDerivedType(tag: DW_TAG_typedef, name: "__darwin_pthread_t", file: !58, line: 118, baseType: !59)
!58 = !DIFile(filename: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk/usr/include/sys/_pthread/_pthread_types.h", directory: "", checksumkind: CSK_MD5, checksum: "4e2ea0e1af95894da0a6030a21a8ebee")
!59 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !60, size: 64)
!60 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_opaque_pthread_t", file: !58, line: 103, size: 65536, elements: !61)
!61 = !{!62, !64, !74}
!62 = !DIDerivedType(tag: DW_TAG_member, name: "__sig", scope: !60, file: !58, line: 104, baseType: !63, size: 64)
!63 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "__cleanup_stack", scope: !60, file: !58, line: 105, baseType: !65, size: 64, offset: 64)
!65 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !66, size: 64)
!66 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "__darwin_pthread_handler_rec", file: !58, line: 57, size: 192, elements: !67)
!67 = !{!68, !72, !73}
!68 = !DIDerivedType(tag: DW_TAG_member, name: "__routine", scope: !66, file: !58, line: 58, baseType: !69, size: 64)
!69 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !70, size: 64)
!70 = !DISubroutineType(types: !71)
!71 = !{null, !5}
!72 = !DIDerivedType(tag: DW_TAG_member, name: "__arg", scope: !66, file: !58, line: 59, baseType: !5, size: 64, offset: 64)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "__next", scope: !66, file: !58, line: 60, baseType: !65, size: 64, offset: 128)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "__opaque", scope: !60, file: !58, line: 106, baseType: !75, size: 65408, offset: 128)
!75 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 65408, elements: !76)
!76 = !{!77}
!77 = !DISubrange(count: 8176)
!78 = !DILocation(line: 32, column: 15, scope: !50)
!79 = !DILocalVariable(name: "t2", scope: !50, file: !3, line: 32, type: !55)
!80 = !DILocation(line: 32, column: 19, scope: !50)
!81 = !DILocation(line: 33, column: 5, scope: !50)
!82 = !DILocation(line: 34, column: 5, scope: !50)
!83 = !DILocation(line: 35, column: 18, scope: !50)
!84 = !DILocation(line: 35, column: 5, scope: !50)
!85 = !DILocation(line: 36, column: 18, scope: !50)
!86 = !DILocation(line: 36, column: 5, scope: !50)
!87 = !DILocation(line: 38, column: 12, scope: !50)
!88 = !DILocation(line: 38, column: 14, scope: !50)
!89 = !DILocation(line: 38, column: 5, scope: !50)
!90 = !DILocation(line: 39, column: 5, scope: !50)
