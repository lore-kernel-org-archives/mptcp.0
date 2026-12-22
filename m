Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952467;
	b=zHvQ9FS0Wb5aFBkDy8QrxA+PDZDXMG6eTADBLI0EKSlrQ55rbOzHMWyOXMuurNI1ayff
	 fPbb1VlzQdcVoYgg3VfFyTx4d4Pcy1sNbh6xn19sS8EYTPKKvvdFXLrJ0aNzUy1dqBgVU
	 8++ftYHGvkPzPvxhRx3Ue9BJ8lzbJXyTy0gqQCYeh59ja357rsFojg3r2iFzjYEN1kBtU
	 Vz+bZKPN4VNXpYJG67FXpNW9XOAggSNKpKS/YJCAVF7JGQJyHFCZBZAxU/xbNZfMTAmLc
	 bog34gAHSUVB/FPF3/xdfKMpV2ndDqWdiRY1/Ag/lnGz2PIfOHjREhOEPJ8+Dyg33tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952467;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ho+vKzX8HO2FVgLG0gxgu+QdHrdb/WgyB9+/JQmj22U=;
	b=O5rSFviOOFD8Zn0h5pORZwAlzBl0pBFq2D0psSX0fnqljG1eag3wbwQ5OON9TieY7+UE
	 1ftGU2BJZztw/fH29DZwDnCUYg4wmzp5iuJuA+o0wo9Aii1Gn+zw0JGKvNiz1BvllNn6P
	 sRGPgPNOwVWec0Dlmhmmv18Zcuzs7XLJtmG9VEDbBOGmA16ZgM5UFG4RY8UU/9ljfdfmH
	 MonckpxNh6/qLndpJ19mpsazl/g5UOBFE3T5BvUa1J0/qXg8YEGPyzoJDJxDeH8El3OZr
	 rcgj2byWJRvzZy9jgthGnUd5AnXgUIzKeEPD//4QIgRN6Ig7tNQVC/B/3pnbyVtyvcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bnlqANyq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C88AC606A336
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 15:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bnlqANyq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A16351F000D9;
	Tue, 22 Dec 2026 15:14:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797952467;
	bh=ho+vKzX8HO2FVgLG0gxgu+QdHrdb/WgyB9+/JQmj22U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=bnlqANyqPM9Y2Ip2eD38CSwfrr9ELg978Xk/zpc1Zt4vdD3ydpBNatRam1oTXPqO2
	 BEBmM/4aDZWWUtCG3QObuRX+3maEqszuAUyhdiTFAhYj6mE8Q1I8G4xzi03g9jzceg
	 nYOhn+U3ZWQWwQRzQX2BEEQrpUG0hcHnWHd5TEWEwU1JdwRnNhdVfD0fLPmRoqWZc2
	 t1pEdU4NTViMkFfmShkUo2giyTra58lnsxdPRHTTcPoz8gjlGOSpWuvWtSqb9XEKWP
	 9jzoVHlx9jc5PoKeYdCm8tXbiBOq9dmxZP69GG+BPvPw/6PjbnCc0JdJqljz61FHRD
	 If2R2NwvwPemw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 22 Dec 2026 16:13:05 +0100
Subject: [PATCH mptcp-net v8 04/16] selftests: mptcp: join: new ID0 subflow
 from the right IP
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-mptcp-pm-userspace-id0-case-v8-4-4fe2ae8655ec@kernel.org>
References: <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
In-Reply-To: <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2604; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=jB+L6FAww5vpsOpixwelfG4sJeTjKN6M+vtbkg0kmBQ=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1Jh/Jzdbsu7dM85n23RzxlCcNdbb7999YnTR/meyXd
 uHXKqoFHaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABNp9mT47zXTNUzMU3P3stgk
 JWGHzwciZoeLvDnU3S1RaevdXSEfysjwwv+bXt0HXpPEXeumtno/nf4j5KnOtaQ6/8U12nMu6mk
 xAgA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

In MPTCP, the local address and port used by the initial subflow has the
ID "0". It means that when this address and port are used for some
operations -- e.g. creating a new subflow -- they should be linked to
the ID0, and no other addresses and ports can get this special ID while
the initial IP address and port is used.

Hence, this is not correct here to try to create a subflow with the ID
"0", but from a different IP address. With the commit "mptcp: pm:
userspace: properly handle the ID0 case", this action now returns an
error.

Instead of simply using the right IP address, continue to also use the
wrong one to check that the kernel is correctly not allowing the
creation of an ID0 subflow with the wrong IP address.

While at it, adapt the expected dump: with the commit "mptcp: pm:
userspace: don't dump initial ID0", the initial address is not dumped,
similar to what is being done with the in-kernel PM. So no "extra"
addresses should be printed there.

Fixes: b2e2248f365a ("selftests: mptcp: userspace pm create id 0 subflow")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
A failure with kernels not having the fix is on purpose, like with the
other tests validating a fix.
v5:
 - Check that the creation with the wrong IP fails. (Clashiko)
 - Moved after the patches it depends on, for the bisection.
v7: name the commit linked to the new expected dump. (Clashiko)
---
 tools/testing/selftests/net/mptcp/mptcp_join.sh | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
index 8ba3b00bf1e4..04011c6ae988 100755
--- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
+++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh
@@ -4214,10 +4214,16 @@ userspace_tests()
 		wait_event ns2 MPTCP_LIB_EVENT_ESTABLISHED 1
 		chk_mptcp_info subflows 0 subflows 0
 		chk_subflows_total 1 1
-		userspace_pm_add_sf $ns2 10.0.3.2 0
+		# from an IP not linked to ID0: failure expected, no new MPJ
+		print_check "id 0 subflow from another IP"
+		if userspace_pm_add_sf $ns2 10.0.3.2 0 2>/dev/null; then
+			fail_test "unexpected success"
+		else
+			print_ok
+		fi
+		userspace_pm_add_sf $ns2 10.0.1.2 0
 		wait_event ns2 MPTCP_LIB_EVENT_SUB_ESTABLISHED 1
-		userspace_pm_chk_dump_addr "${ns2}" \
-			"id 0 flags subflow 10.0.3.2" "id 0 subflow"
+		userspace_pm_chk_dump_addr "${ns2}" "" "id 0 subflow"
 		chk_join_nr 1 1 1
 		chk_mptcp_info subflows 1 subflows 1
 		chk_subflows_total 2 2

-- 
2.55.0

