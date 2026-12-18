Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616785;
	b=rwtGhteHkqWlRE2hoI7uwNhYIc+f0qGHdJgA5Rc6ZOenqqOoUq3Mcwa+HbugTuuKiME/
	 8o/i92vs7UurMOKoWR5aap73Y9ycaPHHy4KYZ4mdEQJeTIB43R/xqFvqCG8tv+dyW7df9
	 nqGRo2mjPZP/fzXBvwlMq3HhKTQjZEkguws56SHy6IM3Wdy7Q8OH9wOy4EV3R62HGGBYO
	 ZGokjvXK+wmDDBxlUf3afjZGK2A9U00TnDlEIucuqILBmLU3rpevCaVce5Ei91Z+c9XRV
	 X0jXj0Kq+KT2hxb963Uo+XnktQ1ux/c/7ofqGwm1OK1uv8JLvA5uYMW0DR7BOe5yQdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616785;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=nkj2JsngbjpRKoKGzM4giumm5fX1CmqWKolZUHiaLNQ=;
	b=5nDf96ZIcrtBoHLPWUrelnJoZ50i5ywXMLYp3W0EZVi6xeIy+23ak0W7mGhEn2wn/TCQ
	 BfGg9EnweiezDmpjBSzuzLBo/cbOVekwCVvFvI1UgDOogAvINjpEWKtBqBxGEYQ2A+wUu
	 4yOyCqUkVE8eyyhUcqWVAg508xi8aiss0jHbG9UrXOm8t5yDxp8VlZLoHt3TNQFJIE3jN
	 neCGRpaoC1zOq6k0ZaY+6EJOXiJbsXDxTQqWhflx2ybd5lr2EQj2UN5wstB/vDOT5gUmc
	 /3Ruyc1s0KwKqB2cmdQvst4/ONHko2BdhoPfZ9Xrj5oFc+Dtl38AGNhBo22IJOyVYtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P15GVhYU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8706F606A682
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 17:59:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P15GVhYU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDDBA1F000DD;
	Fri, 18 Dec 2026 17:59:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616785;
	bh=nkj2JsngbjpRKoKGzM4giumm5fX1CmqWKolZUHiaLNQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=P15GVhYU7VqTH4E6XZYPA/oGNXJc99b90WBfRHianADuTX42q6BmTiqUDiqvG2bSZ
	 79uHg5O78b0HsVjRGZkWzjn62rHlvXkLNjDCZrQb9Op1uTtWPXAOBke5W70noS8ey5
	 XReWmj+Ljeyh/zhdLn+DhNxhk9VWU5L50bk6DBCdRjT+fOFI0cceJNzMucARnLHa03
	 HcqT7ou7KVJKw0sZ8tNinJIghUG6t1QjGlwaY7FdhX3dJvLBEef//lanOhtTbIwYbT
	 ZXzZZRwsfbmqnJySZi4lgr0VyuSSfRYCktp/2GNXBniE03h4liDf5cR/PNU2JuxH7J
	 7n1OGOSMtikrA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 18 Dec 2026 18:58:22 +0100
Subject: [PATCH mptcp-next mptcp-net v6 09/15] mptcp: pm: userspace:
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
Message-Id: <20261218-mptcp-pm-userspace-id0-case-v6-9-97023dab5c3e@kernel.org>
References: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
In-Reply-To: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Gang Yan <yangang@kylinos.cn>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1630; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=eW4dEDARbUaqQyQBON5qXFHc24rjlPwVKuG1VHrZl4U=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJVS5qed7+dJLWoeVVHuozP7ILnJh0MvruTCi7ymBctv
 vVPT9Owo5SFQYyLQVZMkUW6LTJ/5vMq3hIvPwuYOaxMIEMYuDgFYCL6Kxh+s7q3e6xwWWXN+GPa
 Xfmw6klmbJHr6r50rTBmP3/suaf8f4b/bun7/bsnXpm4tvN3r/em/cc4uxZvDQt4Kp137qfStgY
 tFgA=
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

Fixes: 77e4b94a3de6 ("mptcp: update userspace pm infos")
Signed-off-by: Gang Yan <yangang@kylinos.cn>
Co-developed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v6: new, Gang's patch from
    https://patch.msgid.link/20260723-localaddr-v1-1-ce84b865594a@kylinos.cn
    with an exception for the initial ID0 entry, and the commit message
    adapted. It was part of Geliang's patch. (Clashiko)
---
 net/mptcp/pm_userspace.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index fa9ceecd0b3a..4be69069339f 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -325,6 +325,8 @@ int mptcp_pm_nl_remove_doit(struct sk_buff *skb, struct genl_info *info)
 	}
 
 	list_del_rcu(&match->list);
+	if (!is_init_id0(match))
+		msk->pm.local_addr_used--;
 	spin_unlock_bh(&msk->pm.lock);
 
 	mptcp_userspace_pm_remove_addr_entry(msk, match);

-- 
2.55.0

