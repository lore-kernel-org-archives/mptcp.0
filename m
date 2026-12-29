Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546069;
	b=DckeVUGQImAkRRKjuGC5pLyzcvAW0PVh/wkBHaHi0QjOnVeALmZxIgXjlCFi/2xoxpCW
	 IpzYNq77cVTIZtXReJQDEysY7l3d9m/OFhLdGUf7egSHJw309EO3UOPUm+czLjdOZEveD
	 XX062wCODL7qomyrkeUlErvejdlV6x0dKQK5qZTT2cw/38qUO/zFBT/yRryMbSXM85ZGm
	 XckYiPLKns2Jija3ix4mlbYoUN3nJnK8Yu0N6DuzpXXLFBgNXnZXUb5Iv+AdPKizoiSu1
	 obAwPgWfdBdMlAfY0kQca8j/ZxN0V67BOVCEPb08a2XDGsmQzFUEdPpnwo91j83B8rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546069;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=XGN3q/CiMr/wB6s9jWnk+l+WufSwpC7H5kM7tZsx6RY=;
	b=4+tTly85FUyKKzJ6EAOO3rvnyXi/iCf86sUGdHAtLtLGEiuDu2TmyLDwIjY2yKSdFYjQ
	 c4FYvxeLFysBST5J7dH7Jy+ZpQy3/Lkg0YXqqCdWXvQRKRxH1zLo7W56ayfogKRBDYVJ4
	 H7U3eQaw6tb9KVPdjqfM6/Stuyj7HEll9sHX2rZmm4rlN3oe2pmIKEZ57K29ebBGs565C
	 LsD/XJNYlvj7tyy54y2G/4ZU/AjxIQ/DVl55pcaXUrG+qv2ozs+ioPsxp6AUw7syPHWoa
	 AIYvJbWkXU1RgaLcTE8VueZIxEhoJwK+LJCgijE/7eUsxJbBTZ1lp1V+KQXUVNjE2lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SHHlnDDj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F597606A330
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 12:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SHHlnDDj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A92A41F000D9;
	Tue, 29 Dec 2026 12:07:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546069;
	bh=XGN3q/CiMr/wB6s9jWnk+l+WufSwpC7H5kM7tZsx6RY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=SHHlnDDj+7P0eq7OgWU5yHcwHrpmOOdVR3Ml6mnoNmziQ2W1Ir2/dzWx9CtjA3e5h
	 EV+EPBT+t32pGw4xhGcjjMzRrei/9RVGcgViPcIBVaoetlgFuPrUM3zMJw+d2G6/a3
	 7oWx2xuolP54S28yhRR63atM9MkUvnpSieRBnym/Vu7I8ltzqqeXsutApnbz5Qe90C
	 DvJsweg5H3aZzBklni+q/dFPpHAe5z+CJlWxhsdb7BgmH/3auexn5bIB4poBHLUKkY
	 JU/tg7g5pxC0gBvWGbGts4L1mTSqjI9NvZqlNZhtfEtFkg1Va9Yhr7zHDkIcjp8hN2
	 qc7r3Mje4QP1w==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 29 Dec 2026 13:06:09 +0100
Subject: [PATCH mptcp-net v10 04/19] selftests: mptcp: join: new ID0
 subflow from the right IP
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
Message-Id: <20261229-mptcp-pm-userspace-id0-case-v10-4-446ff86ebfbd@kernel.org>
References: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
In-Reply-To: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2816; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=2bsBqr+rLGtpIxLXC/MP1k71G9VyUrVp7urRuOWeyek=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNF7UeWBB31uqFokry73OHC+74FNfLvzvVsHXdv8//4
 nn3fmb+2VHKwiDGxSArpsgi3RaZP/N5FW+Jl58FzBxWJpAhDFycAjCROZ6MDFvW/X8VbLAymG/q
 UvtJHBdWsJlI7tsc+vJ8qPrrrnlP7nMzMsz2c03RuLZuQtbugM+CYc6xi749ecd2YvkVpg/MPdo
 SugwA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

In MPTCP, the local address and port used by the initial subflow have
the ID "0". It means that when this address and port are used for some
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
The error is not checked with the wrong IP: the command just after only
has a different address, and it has to succeed.
The errors of the dump itself are only reported since a following patch,
not for -net.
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

