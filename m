Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110763;
	b=gKzRm8kRsjNUuvv5tnTzIu1zoIEz0yzFCMgVCrqKAugqlylo8uB3Bf5mj1qOpRkkWPCs
	 ztL472tMoxIHJwZqIamUVV4SztRMWHABd5KSVi88fjCc7cw0LAZzRIW/PDylhzqZ/e33z
	 yFLcSjpX+zWYnyTZBk1f8Y7lVfZnoehmMMW/4iKiMObzt2/NfsgiM5bZCap1G5nZMaXdG
	 tkJosNnTFsUe8egaS1EYBBU2w5QHbiQzDieIuKTuDDuS1uhWlUYUtJMw4fHN19s83Eg+W
	 Plpp5fuMYLFhUr4lLLA+VgMAx5Y9DB5j8BVbo+cMZI7+Xsh1ygbIQeqp0HUEdHS1q3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110763;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=yZ68ltJtAhv6JXjGziUFO//nY0rnMv78ZAyPSOk8RA8=;
	b=RiL3KHpaUW+hM2bHEJK5RW6N39AC97hm1AR5xX0H4mwtJmOrNrqtntFr1nO40B6nN3MH
	 TiGV8vFOikw2XLpzKv5XVArRBB4RBWZSA7qZgka3zxrtw7rpVlfGA8FZUMvcs9Y61d9G0
	 81pSJFeDC7iAI7PHN3tz2fZWka8mHVZXnt6acMupk9SOOqjx8RDIR2iewuBfHGAmJSI6U
	 90dY8x3jcsTz6l3vxteD+cP8bSGIrmB9qXFQ4iUVYYBF5GI8AqHUuZikwKGzS/+WngWM5
	 +6g3JNd1XiF1nDxJlCfOWKTumYvQBvFWvr0YpCBMKdWgjcDJILckHGQZjWY3wLh1TKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fhQBIN3A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB6A7606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 11:12:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fhQBIN3A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25F451F000D9;
	Thu, 24 Dec 2026 11:12:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798110762;
	bh=yZ68ltJtAhv6JXjGziUFO//nY0rnMv78ZAyPSOk8RA8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=fhQBIN3AFLx4g51tuRIT9iQfqMeKHN5yrXdksAXMtCl7wQL19hcLW10hKNiPP9B0t
	 +q+wWsrDQQxYP+jZG2Q6ZQ/n8abmr89SVAQNt7G9ji5MTt12ni/0VOPKJF79UHWyPP
	 cWVhwdjqPuAScESr30ki6QnKte6sgsWMrbF0DS3OWUqthrMD+w5mzjfFxrJlCANFgk
	 rEm0b7jvBOxka32LgKR/Q+p3lk+JCAh9SfGFmfOVTPvGLA5EMva3UHpbBLZuIBKceR
	 uj/fSSxWUuL87yw/IO/u6Au39hbMjUsncCpvzLgi1FxkvcBQWXOGWDN3I90nTtRADT
	 Fu3kstJQaDJlg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Thu, 24 Dec 2026 12:11:56 +0100
Subject: [PATCH mptcp-net v9 03/19] mptcp: pm: userspace: don't dump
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
Message-Id: <20261224-mptcp-pm-userspace-id0-case-v9-3-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1909; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=pLqZ+vNQOdpgM6OpC0fu3uxBdkmaNQH3mbNzryhBfYA=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJ1/kllaC3NvR75Rq/aJNXs5O2pDo1uPUenc9Zp+XsE5
 c7MZajvKGVhEONikBVTZJFui8yf+byKt8TLzwJmDisTyBAGLk4BmEimNMN/571fpjc/fH3zkxSv
 sfOcdwv556dNnO8t8D/9hHDpzK+fZRj+xyTka1SwXWMsazB+ddXUcOa8ENvUILVZTe/n+Kgefcz
 KBAA=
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
The selftest dumping the ID0 is adapted in the next patch.
Not new, and not modified here: the Netlink specs don't mention that the
token can be used with a dump, adding it changes the generated policies.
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
index 621e8d0f867d..786aacecfc82 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -681,7 +681,7 @@ int mptcp_userspace_pm_dump_addr(struct sk_buff *msg,
 	lock_sock(sk);
 	spin_lock_bh(&msk->pm.lock);
 	mptcp_for_each_userspace_pm_addr(msk, entry) {
-		if (test_bit(entry->addr.id, bitmap->map))
+		if (is_init_id0(entry) || test_bit(entry->addr.id, bitmap->map))
 			continue;
 
 		if (mptcp_pm_genl_fill_addr(msg, cb, entry) < 0)

-- 
2.55.0

