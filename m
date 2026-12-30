Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656600;
	b=XdUF6oALwdtntGtW4Q7hql8hufOrj6/fsGFjn1TFr2sLq5mKlZj9XH1nhRZTr0Pq3WlW
	 JKxwM8Bhvs12EHrt8hPmZh/fN6zqQzJ2MS1W9kHoj3iRoLkkNfGkBlyRgAoQQKnnhT2Up
	 a0HBlfAJb3Foiklb9T0c6OCLm3XmqS7G6HFlBfQ0L1NicNeeXgN+1i/ViIjUoe68wTTt0
	 89KSQJqz10gkiIe1/xdU0N6WTZOLOb8wC6iL/Q+eUy90vr7zl3CenvOLR4bH9N/8215IM
	 1gltjYMvQWOUHoR/SVuJs2Up4ymwWS6sI8s0AoPNso5Eg8es+2Lcl7gtw0n7XVf1ziA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656600;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=XGN3q/CiMr/wB6s9jWnk+l+WufSwpC7H5kM7tZsx6RY=;
	b=A5i8uC4BwKxqmfAz7WtkPE9m6awPqlEb94selwOPwF6pAN6z+IqLjDbQ5hQkU/Pn0KlF
	 zY+CZzh0ckY794ZHf02QYyaV200vklMrYzGs/DJmC9/J/++DJvMpeaO1C/c+O2/mkWzli
	 VJGWYgbiHmJkqdnQuM8fGSPvrJjCI+/F7G0YrkLXt5kc0uqFZWJxslLquANbUJOyAzK3o
	 DUfmsiJxz8nqLVHdaK0Pefy+Z0KhREY1eiVEsZ9eGZ7bZ1z5G8ZpX0H/1rf39XdlvyGTe
	 Pxz5HHp4HwSRctOZz8CtVRlPq5Mt3HGKlSn/Zi6oR1FhLqf2qb2mxrVWrDgT+gH4nSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OB+G2Ak1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16582606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OB+G2Ak1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 427C31F000DB;
	Wed, 30 Dec 2026 18:49:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656599;
	bh=XGN3q/CiMr/wB6s9jWnk+l+WufSwpC7H5kM7tZsx6RY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=OB+G2Ak1bbxWbhSDif4m37Wp8bLrz8FYMLWi2A1moMPF8SA0gwdHx4kusTQndBy6Z
	 ATZOmtmJ917l+HdJQZnRe19o+3bG+T9GRtZW1FgG6RDTkEXZrh7OIbYMWf8On/6/Gz
	 8qe9g2lfHOLmjZma7am2ACDSBmJRPROrPKtXtGVHMZ8D/lBZWNd+A2UYhm1m+c1NHh
	 fhCHEOgvIZRyjz8fIi9MvFTn42QZa7/0Snf7ItaBwRBjbDr4E1rus3TPBcrhsCIq5m
	 DtLfs6TLuDHV5DFH9hpqaQNyQ22ppicCWaAnEyLI7sShKvGPlegwqpSXPnc5YceubA
	 bdsoRXcXxbT6g==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 19:49:37 +0100
Subject: [PATCH mptcp-net v11 04/21] selftests: mptcp: join: new ID0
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
Message-Id: <20261230-mptcp-pm-userspace-id0-case-v11-4-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2816; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=2bsBqr+rLGtpIxLXC/MP1k71G9VyUrVp7urRuOWeyek=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNgzzYKvm/zJv/UPTGg6bNE69w7lq2xoPHuenV8aAzf
 jpKAk8vd5SyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAExkChcjw3GTi4U+/ZLRgs7h
 WfcPigXpf466cS84qmRX0FO5NpX+Mob/EbX1qfNdKys7VnQ06cgWOiptKDliuO/+vK6k12axPou
 ZAQ==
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

