Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851149;
	b=zuTDWkSPPPMddmwL+faBGBBKadPxNVs4cHWKxJxm9LIYHVY6/abqc/MiHn4KtkkYA0kf
	 OrRto4kphCLRnu/dS0ARZfi9DESxruuKvRZuoP5adVlwjQoAPakliMmzgzhh01uPY753J
	 Vc0UXfCCK9dZqutMCZHcsCUhfZNpnWlP2EJyuWJkZ7TZY2tFVlkiY+b5RKxO1+iNkuy3l
	 pIbNcuBgtFTZoU+wKHGjc1PDehTNo7SVcx2QqG3HOhWEFghOPtRZKt0e7RPKZ4yvyXxlX
	 MJ37VftXI14H3P76wCX2YxUdmSfES9O7ymLFPs8SGdW12WLX0FZ9VINMuX9NK5BH0lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851149;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=DrfCWrUTQrOxr8KhwqjwA7nKuARgAUc2M83bS+yuayQ=;
	b=OvyQW49iu1/RV6x91fR/hCJjpEi6t29x3GM1cA6fyIwDWVV+y2RX5bakHDgsBJ1BA+HO
	 ZH1WTcQQYFaUotIEz+rXrHCrXYCiAfNjx3oSoN7LPlsPaL+lWdF7k2epSbqtnbbjuzkkx
	 jRCgtyt6G8MGTyTVqhkG2bZ0GqeFotOEchwmCz4oiNcji5ZHrBdWC12BkZddVVEje4iIP
	 5ZgyYP5luxjLyjroxmMK7kAlhoCjna+8/9JtsD6RSpBbqWE34N4IepZ7DLEUAYnE5Qoub
	 Q25xlnf3sE+QRon/q4LdF9PiSyjR4fcqGkPTMdUl5B+95oXcC4ulqOM58A7ZSfcKLdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UJXys3+5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56C1F606A69B
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 11:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UJXys3+5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC8801F000D9;
	Mon, 21 Dec 2026 11:05:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851149;
	bh=DrfCWrUTQrOxr8KhwqjwA7nKuARgAUc2M83bS+yuayQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=UJXys3+5V8KMGLoI2rJTOU0sZl8UMtNJ4deg6osY8l+eLVlB14aixDNq7nZhxHR8l
	 2pQJjFR4HNBTrWZVQLSWfgzWWtl9ChnW1IzsDueLquPMNR+JTjkgXWrvDNYk2GoEBx
	 2UMR5Y+hSoTpjEmg1kzINfLTNFVofq6RbuhAm9Iaq2Baj5OQO3nHoo9XSPZyhsmxks
	 QvTw2MJqfVxrFC7HG/69YIXLBeer5g3KNAbTHrbC/4KEAbiW0tjotJ2USJeB4K6L0m
	 axXoOHHkkK6SA4jtcRdXUn3aceNJ8cvwT2tUSh2TXgTQ7pyeQE5r/E0Mcr7w6Zdi38
	 DYmunbzOXvLIQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 21 Dec 2026 12:05:21 +0100
Subject: [PATCH mptcp-net v7 03/15] mptcp: pm: userspace: don't dump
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
Message-Id: <20261221-mptcp-pm-userspace-id0-case-v7-3-afe925038cce@kernel.org>
References: <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
In-Reply-To: <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1701; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=2DgBj+R8HM9+B2spKwFAekZ4kSdUK4qYy53NAUlrN/U=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLI12f/OifUSm7F3p7KcjdHVKztPMPuU6P1bb/Jnr+1TA
 YtZulc5OkpZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACYi+Z7hr2D/o8aligkaa872
 cMsvEH91OmnumxcdOUd8JH/MjxMr383wP3GNWzZrbuTRQ2+W+STWNXr/W7TeemrmpGZpyW/RU7Y
 4cQIA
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

