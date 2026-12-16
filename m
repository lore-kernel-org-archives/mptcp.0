Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421201;
	b=S+lKVdS4xQ6MA12HRawYLonq6kMKJr/NcqiN/wOiV/2458BMwcyUxWyN/64tQpwq3JBG
	 h/t0t1PJvuSAJKX2NvYZvlH19JTZ53wkFbL5q2EwwSMjH6zS4s+K8vy0rQzK8I9UA+4cA
	 scf+urIGRfAyk9AyL0hU1d1z4u2RUrsuNfoJ30WbA003ZiPcEmUN4VMCd02JiBT656Gve
	 jYbBRuza1OCVoy0g0ZvmZ9bijO5osmssa4HslvbIHCxaUFMsxUCS0whcTkTf6JmoR/nmC
	 tVgVq3WxLvnIKbLA/yd/vaDPZy5vsNwh01FsMUAMTfZqUObzPhKvUbJNo6H9wQO3yGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421201;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9IP1MGoVsCnG8Vq/9jevA6nMJiPhByMGpE/lwhJOep4=;
	b=IAN2e/c9C3uOX0355PTPtoKRcWL395HDmYNxzx0UxmDq3fnIeiT0OOpjyIP8VfUERWDD
	 o6V2rYifgOTJE8T7jF/YC4R3URgv3sc8qDYLfkNrZT8Qtxn4RZO3U0YGNDNCyM3MNVunW
	 4FPfprSLwPisrOHNMbmqC7Oi2fOhhVeF1cvPAMIRXRzxdLTyWcygX9S0BXVQdOVEwlbLR
	 lQX2Hz0d1fnWX0a3xiBvR0/EC4MzfYo4iUF9oH3Xkv7UAqy8FcZblTXKLKTHJfQbwKZFw
	 Q0VFmMecEbBIywi7ojqTlM2+xCDIjjrkq4Mc/wj9EtABtLXOFFGARPL8AJyHRc5x9aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CBDE1Lf2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01A5606A321
	for <mptcp@lists.linux.dev>; Wed, 16 Dec 2026 11:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CBDE1Lf2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CD241F01562;
	Wed, 16 Dec 2026 11:39:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421200;
	bh=9IP1MGoVsCnG8Vq/9jevA6nMJiPhByMGpE/lwhJOep4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CBDE1Lf2MQs8GiE3RsNqvn7Xe7qx4kZ46mFOy89rUIWbcv+qXclsiJnd7nkmExn9Y
	 rKTXbv178NYqzt9UtPOaVoV6CHyoFe6vj37O8akDx79/L/7kD7i1gKxF5K472pl87L
	 mmMv8lroXcCF76h8uW+SM4LPA9zD/PMzS89Oz6Na2UTBnvqMoKUlxjFHBqFPCNMvMT
	 5e7GqkTqYjVHKC9XuJqugNVuqsvodBUhhgvZlWtDvJdDDKDVC39QWOVnTCA5k6c3Xi
	 P8QqZgvYGM5WnC5+SAFFm4rBkfVvxDRNdD7X+9EdzT3ksxxkk0SOPGDtaVJOMoX8DH
	 dyZKt7WM+/YWQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 16 Dec 2026 12:39:41 +0100
Subject: [PATCH mptcp-net v5 03/12] mptcp: pm: userspace: don't dump
 initial ID0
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
Message-Id: <20261216-mptcp-pm-userspace-id0-case-v5-3-df1a58dd66f9@kernel.org>
References: <20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9@kernel.org>
In-Reply-To: <20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1701; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=ZMfazKA626A8Y9AyIbsu9N+6PLqQZ8pbXV4zY1fmiHs=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKVKto/T049eG+N8T5BWRZVNkM7hc3au09bqyhJn9jcN
 zFfL2d2RykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwEQK7zEyHAxN8WYTvfplofuC
 NVN1wjRtD0X7N7v0P2OYLJVUfHrCbUaGF0+5fRrdP/TtuXSMQ/Vav4mj6s2rdSwbY3t3rDn8gn8
 OMwA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

With the commit "mptcp: pm: userspace: properly handle the ID0 case",
the initial ID0 address is present in the local addr list when the
connection has been created. Not to change the previous behaviour, but
also to have a similar behaviour than what is done with the in-kernel
PM, the initial ID0 address is not dumped with the rest.

All ID0 entries without a specific port are linked to the initial
address and port: they are not dumped either, even if they have been
(re-)created by the userspace daemon, e.g. with a new subflow using the
ID0, which was dumped before. Such entry can still be retrieved by
asking for the ID 0 explicitly.

Fixes: 34e74a5cf3b7 ("mptcp: implement mptcp_userspace_pm_dump_addr")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v3:
 - use is_init_id0() helper, to check the port and not the flags
   (prev workaround, but doesn't work if modified later)
v5:
 - Moved after the patch adding the ID0 entry, for the bisection.
 - Clarify which ID0 entries are not dumped, and the "get". (Clashiko)
---
 net/mptcp/pm_userspace.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index 0a61b18507eb..109e3df2eca3 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -679,7 +679,7 @@ int mptcp_userspace_pm_dump_addr(struct sk_buff *msg,
 	lock_sock(sk);
 	spin_lock_bh(&msk->pm.lock);
 	mptcp_for_each_userspace_pm_addr(msk, entry) {
-		if (test_bit(entry->addr.id, bitmap->map))
+		if (is_init_id0(entry) || test_bit(entry->addr.id, bitmap->map))
 			continue;
 
 		if (mptcp_pm_genl_fill_addr(msg, cb, entry) < 0)

-- 
2.55.0

