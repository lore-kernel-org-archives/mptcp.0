Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656607;
	b=td9iYjK9cJOZAsb+STKipZhWD+6gxMjyMoQPAiTNj52k3X5dbLRsYIGeNXlTh8pzQNzh
	 seQeX7tC4MQ2VA2ecIvYq/a6Gve4KMwu5kwvJoq36ex2D3Dh3LTwJsZQgXQy6leBJwMIT
	 m447i2sY9Mn16E1mFQGK6U+RVkLbT2czOlXC6E5HW+AVTrDKh0Tj6d9DRjBA2twP9Eh5m
	 Ua20/A8/rzPY0x6DeVlKM+E7uYh5sytRLcGJySYdFOG0bj2fWgCcHjfl8H/SGzVVNvJMx
	 JnnjRskKOUIIPLCZAar+OgPwvnkxhW+WSvbjnhls2ViGa01MX2qz1ozX2QvaiTBrZgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656607;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=XawHLd7b5OYdECRd/4/Fpvwrz/agOy/QvmIpI8ts5U8=;
	b=fnqBvxO4VLCM/dfwzDWIDFaIXjDhfZoihmJZ/i1u4zaO3Ran3PboqPztQTK0gwkEFO9A
	 SDOgVJ4LMyjB/hwx2hM+cZNKaB0a7oKDHqgtru96o5uAohXEKfM8BWju5xQMHeyOdGE1h
	 dlTvV60sA17Qsfpr3zrqr/5QFOyu+bP+l2ZACkkra4BLgr1hLiGpm0ODIL9Ign/o8k00H
	 /30KKIIVJ68i/hhAkPSAfZie3JAdRHZZKHg5PkSZNG8ks4+PRg4FUHbc80YY8F3MTU7ag
	 ixIYo6IwoDKCvnOap7aTS1dAX7+nl4akmxT+VsZIHtNRUJgDXN9aYmtrf2zQ9Egt9wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RR/vSPJY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51108606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RR/vSPJY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96F2D1F000DA;
	Wed, 30 Dec 2026 18:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656607;
	bh=XawHLd7b5OYdECRd/4/Fpvwrz/agOy/QvmIpI8ts5U8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=RR/vSPJYDysGoJxo/wPI4xaFDrpu8cw8xMlQj2Pf+SwCTj06cjXTpcdDMek83lSP2
	 FKV8q3wqwkVWcOim0y22vCegd26QD64zhW3wgNgAKzDC0ECTY2CZL34EWk6BK/NwXc
	 Eq4b0leNOvIi5AYU5m0GHYPH51eMuNd9+24FwFvmVJAVIp1pZc0TlcuHwV9wXwYebx
	 tGLo7X6ouDq0JDF5HB8CUXNRfm7sXT4ljTajEJI1EwAvOuyWiSiMY+9dtheB3URg/v
	 KCsgmNg6E4ED5W4ANv73mcW3Y9u53a/gl670ilJSwzdEblKMFgcI1UgIp5KBrMJ+f2
	 VfeXITIwvfw+A==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 19:49:46 +0100
Subject: [PATCH mptcp-next mptcp-net v11 13/21] mptcp: pm: userspace:
 decrement local_addr_used when remove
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
Message-Id: <20261230-mptcp-pm-userspace-id0-case-v11-13-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Gang Yan <gang.yan@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2207; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=dm4fMgevXTgBri1E4xhVFXjwG1DmV32yu8XKXcHjPd0=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNg3ztXqWu+fPMd+GsemXlRYe2X657HnWhgW81z6+NU
 TkHv97x7ShlYRDjYpAVU2SRbovMn/m8irfEy88CZg4rE8gQBi5OAZiIyWuG/xU+PD8vMIV0yEVu
 YWjLaqo8dLPTouNSSugSprBW0WudTQz/PRgEPdmk1aUmi7N4LNENnxu78cn+Wcc2b3v4K1lSIe0
 vJwA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Gang Yan <yangang@kylinos.cn>

mptcp_userspace_pm_append_new_local_addr() increments the PM's
local_addr_used counter when a new local address is appended, and
mptcp_userspace_pm_delete_local_addr() decrements it when an entry is
removed via the subflow destroy path. The MPTCP_PM_CMD_REMOVE handler,
however, only unlinks the matching entry from the list, without touching
the counter: it is then never decremented when userspace removes an
address by its ID.

Decrement it when unlinking the entry, so the counter stays in sync with
the actual number of entries left in the list, except for the initial
ID0 entry, which is not counted.

Note that this patch depends on "mptcp: pm: userspace: properly handle
the ID0 case", "mptcp: pm: userspace: ID0 is not part of
local_addr_used", and "mptcp: pm: userspace: no ID0 exception for
RM_ADDR".

Fixes: 77e4b94a3de6 ("mptcp: update userspace pm infos")
Signed-off-by: Gang Yan <yangang@kylinos.cn>
Co-developed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Not handled, and not new: the RM_ADDR is dropped if a previous one is
still pending, see the note in "no ID0 exception for RM_ADDR".
Not new: the counter could also be reset if endpoints are flushed while
the type of PM is being changed, fixed by "mptcp: pm: kernel: no cmd
after a disconnect", in another series.
v6: new, Gang's patch from
    https://patch.msgid.link/20260723-localaddr-v1-1-ce84b865594a@kylinos.cn
    with an exception for the initial ID0 entry, and the commit message
    adapted. It was part of Geliang's patch. (Clashiko)
v7: name the patches it depends on. (Clashiko)
---
 net/mptcp/pm_userspace.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index 439ea570aa77..5a7bc209b342 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -359,6 +359,8 @@ int mptcp_pm_nl_remove_doit(struct sk_buff *skb, struct genl_info *info)
 	}
 
 	list_del_rcu(&match->list);
+	if (!is_init_id0(match))
+		msk->pm.local_addr_used--;
 	spin_unlock_bh(&msk->pm.lock);
 
 	mptcp_userspace_pm_remove_addr_entry(msk, match);

-- 
2.55.0

