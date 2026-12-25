Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201496;
	b=yfPstWeeEERKR9LJtE9vxyVyJkffsuwhId0Q/DP2n48N5yOCubKam/+1roLioOuoBQYk
	 XY9bBT6MyqOEKTNZ4VAYQlYpKnwvFgEDUZGkZbXEAQGQM/eAgVHgNYC8UR2cB+lKDsmuk
	 9eAuEfKyvqC9n3laGxYy5VYO2LJAbfoMsiwsg3y9DK7XmV0sXAbuQSi/KbfhBM9Dq5YTY
	 vjt0GW/Lzsmg/s8C24W1fw4ti79MMHSEVJFsyU3ZoxWZeFhH01Rlkdl//T+i8ANxC3y8Y
	 +OT/PAXvC2R4cqMeoMHOX1IZ+Z4X24AvT766M4cdqU/QNERHPvXupTkzrMALRh5zCUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201496;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=wVpnP1lvd06Vtg+YXfZQOf37PuCrYPUNgrxEuQ9TviY=;
	b=mI4VamBTbILbBTRdpxxYvQET5MPIqQR/kAOXZyI8Hp2lz1mvEfBjcX0GC1orhEHXKDJv
	 be1Cl+JQ4UhZkNOOZY4Cx+t+B5PAFNGrwEYjX31BkcaaBGdsGpOtWWeGIkT0Nb+p+j9Wp
	 GT5wWBK4t4HkwRBs7tzjBV2hEZLDJv1sN/10j3aFaQ/G0RKrI3zzcnUJk12/fu1LSAvQz
	 xdbPIVAVvyR/um7ajqdfdcrk81Hx7q9JrqDJVNbasooXNdZD1cKSLZMbOi0TstWkWiB+r
	 jX2+jaVkWyjMVXZR7Ncn7PY+yRxZROUK+UozQ2y/f7DothmpOH3XocRwC8xcSc8xrAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZ1seSeU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68479606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 12:24:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZ1seSeU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3F971F000DE;
	Fri, 25 Dec 2026 12:24:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798201496;
	bh=wVpnP1lvd06Vtg+YXfZQOf37PuCrYPUNgrxEuQ9TviY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=mZ1seSeUsC/FPia9zMq4D8uIzdiQnJX508/pVC0lIYxJhtw27vovnPg4ZBT1HCWGb
	 fwCwMaLYVLKBof50lKR/BDAIOdUnJnL3oamGiCn6gihHAFZcHqzTDGhSQibSePo8sb
	 a9QzETvRpsDB+SqgSNhCqDBExaq9+ozhDK0YvPwZjy8WOUa2c6XWxzwDHYB1BIawP1
	 Y3wJeL/rBo5P5iEMdtd2uUSEQl3SWzL9HRwFu/qUrbKXiOYL5BCvUH7DI0D12hG5vm
	 3jePlEqLmESqRGph+AJ9YDQ7cAEWo7+F6iHg/CzKhFfuxr89vH5uK6BttCFVlXWhP6
	 3tg6aCVomHnxQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 25 Dec 2026 13:22:17 +0100
Subject: [PATCH mptcp-net v3 13/19] mptcp: pm: userspace: don't set
 accept_subflow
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
Message-Id: <20261225-mptcp-cmason-fixes-extract1-v3-13-1a7bf2a84b41@kernel.org>
References: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
In-Reply-To: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1908; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=okLZE5ld/0TK74uDe4YuUD+30HAB8c2AyPgJ/udtHbA=;
 b=kA0DAAoWfCLwwvNHCpcByyZiAGsuYIbIWiRnt6zkxa/H0GxiYFCPs5YgF00WbzF8Qmi2QDB9o
 Yh1BAAWCgAdFiEEG4ZZb5nneg10Sk44fCLwwvNHCpcFAmsuYIYACgkQfCLwwvNHCpeTNQD/dm1H
 loHSsEVQTIiutg8zvuF7bmhuo184UC7xsBrO7poA/RS8Y7c3nwhxkpZPnR0HCOMaR6afBmwLoE3
 VI9otzeMB
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

accept_subflow is only for the in-kernel PM: with the userspace one, the
MP_JOINs are only accepted when a daemon is listening to the MPTCP
events. But it was also set with the userspace PM, when a new subflow
could not be created via Netlink.

Without such a daemon, and with SYN cookies, the next MP_JOIN requests
were then no longer refused when receiving the SYN: a SYN-ACK was sent,
and they were only refused when receiving the third ACK.

This issue was found by AI code review agents (Clashiko and Sashiko),
while reviewing another patch about these creations. It has been
reproduced with a Packetdrill script: a SYN-ACK was sent after a failed
creation, but not before.

Note for the backports: the WARN_ON_ONCE() has been added in v7.3, by
commit e99c1ca89071 ("mptcp: pm: add WARN_ON_ONCE guards on
extra_subflows underflow"), and the names were different before commit
c5273f6ca166 ("mptcp: pm: rename 'subflows' to 'extra_subflows'"), in
v6.18: simply add the new condition at the end.

Fixes: 77e4b94a3de6 ("mptcp: update userspace pm infos")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v3: new, for an issue spotted by Clashiko and Sashiko
---
 net/mptcp/protocol.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index 0c41ebb0e402..085aa0018222 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -1293,7 +1293,8 @@ u8 mptcp_pm_get_limit_extra_subflows(const struct mptcp_sock *msk);
 static inline void __mptcp_pm_close_subflow(struct mptcp_sock *msk)
 {
 	if (!WARN_ON_ONCE(msk->pm.extra_subflows == 0) &&
-	    --msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk))
+	    --msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk) &&
+	    mptcp_pm_is_kernel(msk))
 		WRITE_ONCE(msk->pm.accept_subflow, true);
 }
 

-- 
2.55.0

