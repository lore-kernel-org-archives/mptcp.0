Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110769;
	b=V86VsiRhM6+McvaSvlMOyvLIgr/GS0sJdTsAgZB1v2eICN3NptbTmmzErzwGRdXwqdQF
	 +S1cHh+qTtd0I5I5SggtxbRNq6173fhn2QSYyg5FtO9S1O3HHvClHOlxClatM/W9ynN12
	 4hAQ220aoeSPS1Yhh+MSrKHuEObZfGUTU6fiQ9i2KEvGjTN2X11ZkqnFgsae0TxpOH7wN
	 DjB3Y3aqFob/EnaDNH5+sYedvkF9l4PEc9J+s7QJ1yPIdgOD/4gpx+hn/ZQHjdN7yBOW2
	 jMqff/F/3VRvQWcAO0Ky6hiDSEcOGKmSmc1Gdqr86QDOrbujBWCoe5f8vebHe9NTq7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110769;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=KH/Fh4BheN+ekfQO5wwshsX/1z0UN1tX5Ef1RN87RyA=;
	b=hQ8wiWMX9pcKoQZxKrzmQr8U2A0ALxTSSvLzfU9Z/UvtU+ErcIuan7ZutbaHMlFb0xwc
	 cHQjGGRN6XXmwXJyfYvSixh/59uYmij8/9mLC7Si43XtwU2/7hrHeCHzxq1cOJZtOAqfU
	 pc9vheAjtSAYRQR3fn83d36cqYkmbY8MwrsdLTvaZURkw2V9y3igeb3FNRW6frZe4FDfc
	 FX55G4ExfR+kp5+dKTwsn5j4iBbsyluP6quJqAU7NKX+YQWkTSHPwFu8wIkJraWVwnMtl
	 IwphasaPsWMKjDi6V63Gm3a4eXyEd9nD0o3wPQ1umISYtCW3wMo0FZOoD2Dbefe1FnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YWtFWquW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 650DE606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 11:12:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YWtFWquW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAA811F000DB;
	Thu, 24 Dec 2026 11:12:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798110769;
	bh=KH/Fh4BheN+ekfQO5wwshsX/1z0UN1tX5Ef1RN87RyA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=YWtFWquWlashNGKJgOj6pgPdLZYgBSUz2F0W3BZtgBm1wE9QraErRnpsSgG/Onx+l
	 PJKvtFVlcUvjWdD0MDCmymVrSeDfYR9vElFnbMW60+3bjn6sQCgHKab5mMPYKU36P+
	 c7hlkmnuKm+cLPYhBp24eE1vxFyJBAfSw01rHUBcNTdKIMmjqmhFrJVBBvYgrk7vGk
	 r5Kbbqt3Oi7kHGQy5P9F2h4wj9VLj7uI2srYtAh2caLOfNjP4mlL3F7JJ4K+ee7iM+
	 S9BUqxMaAZdWtce8EcuNdbfBlrrkU3y37pBZxAhyH+HmMhnHvjj09iqgF4gItoum5U
	 d0b+en0XRNCTg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Thu, 24 Dec 2026 12:12:04 +0100
Subject: [PATCH mptcp-next mptcp-net v9 11/19] mptcp: pm: userspace:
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
Message-Id: <20261224-mptcp-pm-userspace-id0-case-v9-11-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Gang Yan <gang.yan@linux.dev>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2023; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=O3t6dFGMilcJ39kgq7C3Srsk0BQ57bAu6qEHUV/xrXE=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJ1/slz2TzVZeCslplqodl79qaNPOdN9WIDz+gXXc1zZ
 2lrPeXpKGFhEONikBVTZJFui8yf+byKt8TLzwJmDisTyBAGLk4BmMhPM4ZvVhnS+rcSJzbq/E0J
 NPsnsXuKjljKxQPi2etkjnSpxgcy/OE/11NpNb18obn3749Z+wsN9N+5HbCrq1BOfm2b2CoRwwk A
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
v6: new, Gang's patch from
    https://patch.msgid.link/20260723-localaddr-v1-1-ce84b865594a@kylinos.cn
    with an exception for the initial ID0 entry, and the commit message
    adapted. It was part of Geliang's patch. (Clashiko)
v7: name the patches it depends on. (Clashiko)
---
 net/mptcp/pm_userspace.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index 6e8332b9daf5..0073ab3fa3ea 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -365,6 +365,8 @@ int mptcp_pm_nl_remove_doit(struct sk_buff *skb, struct genl_info *info)
 	}
 
 	list_del_rcu(&match->list);
+	if (!is_init_id0(match))
+		msk->pm.local_addr_used--;
 	spin_unlock_bh(&msk->pm.lock);
 
 	mptcp_userspace_pm_remove_addr_entry(msk, match);

-- 
2.55.0

