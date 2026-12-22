Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952466;
	b=eWBk4/0v+1hpLMze5JdQIhhaHmmJjKJqDSq7mXouws8TBsUvF4GME8zVTVmpRdo/88c7
	 TJWscgGGXGJ2Hgr37aYgTzo86GBCyRjhCYOj0XB4wSjWfiIfcbhmsIGWUOGM/ALK4yEI6
	 W+Dsgrmh8RaZW5/zM+4nfwyMBFfcWUW6ihNLq5N3QJIxcHbjXOuMkvlQdo0xKNToY0zAy
	 SmW6FV1nWwaJGj/hmgYTfXg3LEUgq3Hy8mHUcak29eDTdMZA6OkxmepyLtiZxohnRnhhw
	 7aANp6ZTfbRmAeXWy671D46bsFeLmCtukDPNvuxTvSx3i98BzhxvN5VuU00xhmwtntA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952466;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=DrfCWrUTQrOxr8KhwqjwA7nKuARgAUc2M83bS+yuayQ=;
	b=Dz21mc8CudlwhQu5ZjcTo3ErRlv8tsOYR63eevllHyrH5sCSojEESMyx7+T03xn8623y
	 PkBgAvVRS3PPSD7MgDNYji9z/M37UFOwOtGhnm9mRrtYzWYIzmAGQPc0NmMqIFZAm1qqw
	 36nHvPxmjZ6Qn3nYgaHH9VLIAquDiinQqqCNwSGyE9rAbNAa23nUCCUNN3emonfWPh9e+
	 Blb/QuQiX1EW0soVxxy+izUyEqEndfu3qbw1pIiILz6U93M7NUQm8wAzMECgurdZLDuHI
	 Iuhj1cY3zyWIRNYfkaCyKX+EqoTHKgczUoSdE5s5mR7Ve10y5WMN08TgfbI0HHkMLVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KceS/gPQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FFBB606A336
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 15:14:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KceS/gPQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE1331F000D9;
	Tue, 22 Dec 2026 15:14:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797952466;
	bh=DrfCWrUTQrOxr8KhwqjwA7nKuARgAUc2M83bS+yuayQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=KceS/gPQYJAnhE9iDJXmGy4LTC6QFdwKWbkhc1eVjXrJcqKtWvLEW86IRe0jdTu7A
	 B5Ttg75+BvgfQNLZvBkuHKJwuV4bwmMuIBv7pglWeNdkHMY0qXbTvZz79iUD43Z0Op
	 dKqgV7F1RPhuVLnTMJLm9+2mQbyaBCzMYcJAo4sfTIgoiXXHd+B/KQHBseTvtf9EzU
	 0nsCdtb1vxV06sQtwWVUR0LGWxDy3CwDS1gBLozO6tPQ+ZMUsVwT9FvWhXxim+OBx6
	 o/yg6vfxb/PLCSOM/BBgb60ASE6cJ0xv3HDCmTQwrO+Yk9Dw7pjSv8Rn8C7bGOi+6p
	 myjnZfEnsiVJA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 22 Dec 2026 16:13:04 +0100
Subject: [PATCH mptcp-net v8 03/16] mptcp: pm: userspace: don't dump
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
Message-Id: <20261222-mptcp-pm-userspace-id0-case-v8-3-4fe2ae8655ec@kernel.org>
References: <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
In-Reply-To: <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1701; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=2DgBj+R8HM9+B2spKwFAekZ4kSdUK4qYy53NAUlrN/U=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1Jh/JT40TOBD9qtPfbt0crkbNCSu+Msz6zpml/O9PX
 82zwNfdHaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABN5Yc7I8CFlOu8Smx1fr01e
 8Thp5o/2gF85NQ1THWt/b1M7IJT58jEjw/FvIYwtVxeKlrOe/pag+O9mUqrvzNR+cQ5GKUEb26j
 T7AA=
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
index 41e2be5468ab..f651e636984d 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -683,7 +683,7 @@ int mptcp_userspace_pm_dump_addr(struct sk_buff *msg,
 	lock_sock(sk);
 	spin_lock_bh(&msk->pm.lock);
 	mptcp_for_each_userspace_pm_addr(msk, entry) {
-		if (test_bit(entry->addr.id, bitmap->map))
+		if (is_init_id0(entry) || test_bit(entry->addr.id, bitmap->map))
 			continue;
 
 		if (mptcp_pm_genl_fill_addr(msg, cb, entry) < 0)

-- 
2.55.0

