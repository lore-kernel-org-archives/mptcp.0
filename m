Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421204;
	b=k7xriJR6qq2IDJTcno6XOFWmmErGvI3Ot3Q8KRgUoVGkil9i4MxqElCym3ijlh/M9vU3
	 oJiWV8QAr9J5x3xdUrPFfr+aDRpN/ndInXicqS7Kn9xc0HkGBDtDn3lMhRTFvecPEP7Tz
	 ZMYNpCkQBaSr3b+sjg8BuPecj2V1qw48GQZ0lWQUbznGWz+pdvfTbPgBuuRxRiFTXqKCG
	 leindvpeuh0d4eJrlchsb9YHTz8TL3QsWED9R+GFcR0tVaRihbBdzQITpqbU85Jed8473
	 eWDQ9qWuG6Bk/pB4udRjtJd1kcfeS5OKE5kHRLsPg7SvxjdpyfhUQVnCGlPaXapb5pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421204;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=g26j2HYUpwo2VX/FtuexarGoFPBlngly2CDQaTbUXzU=;
	b=15oNtIEUDFC/730mJke0k9S7WD+5ouQ9FA7R1mJTXaKsf9p1Xj/gQgIRU8jhVceiW8/f
	 8f+sF5rrU68TtRzXq/PIRuMuedk4SIOZzFuP6iu8FqxNMHEN432hdj12qny53THCWpFPY
	 wltlNtPWnA1bVsHVHpXpVFJHo86aRbZYreXGgcalFmlc2ex1NwFI8Cfprl2y5OU2RSsZ/
	 vNYMjRBexZQzOWbhgSTdpFgABt3Xie8DH5ALdQPsMvSdum0GrdHBA9yOp7FcM0Q9urEke
	 k9ooR0gVzY3GX2ZTWgh8v+4xKwixwTheQbdM0XC7zxgwfzYzb3hjcSh0zR+IzcU5lqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHWc8out;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA40606A327
	for <mptcp@lists.linux.dev>; Wed, 16 Dec 2026 11:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHWc8out
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B6441F01562;
	Wed, 16 Dec 2026 11:40:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421203;
	bh=g26j2HYUpwo2VX/FtuexarGoFPBlngly2CDQaTbUXzU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=DHWc8outWSZ9B5+Eff0P0gChPrV4AwZmJUBt8yHqblg2Nu3mm2mvhmMj4E8MdIoWb
	 O8dSq7FxBhn5ZcX5au28WyewWOTE6JijxH+0S5CIgEcCF1xgVUKhOfZho5d5OleOK5
	 qnjn1dSZf32Do2ocpLimLpz71bOhRlGo2O5BK+lMO1e6ZSuBFXQTSYxq8/msFM9YGh
	 KKx4KCYD2sIlQOD1Ij+iH2gJ0aOrdBF2h19mGQyYST0QrA8CQfZgLjp8MV6Xs4Ys1m
	 mm4lvDnUlDEmbwJHxgxjWwEovhK4Euqn5Tf2wRR98t8Zm+QsW4be9FbGAvaFIvL22q
	 rotIyQlM7cW7Q==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 16 Dec 2026 12:39:45 +0100
Subject: [PATCH mptcp-net v5 07/12] mptcp: pm: userspace: allow announcing
 ID0 addr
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
Message-Id: <20261216-mptcp-pm-userspace-id0-case-v5-7-df1a58dd66f9@kernel.org>
References: <20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9@kernel.org>
In-Reply-To: <20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2315; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=iNNv2zK/Gl7bQmN9fPECy/E/oqObNjU5sqxkvvGmLjk=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKVKjr9VcTmvA7RPT0lXlh2uUt45Q+W+at39zl6FRoqT
 c/YoHimo5SFQYyLQVZMkUW6LTJ/5vMq3hIvPwuYOaxMIEMYuDgFYCK/3jAy/OHK2R3+NGDhq+WH
 o2Rdm1PiucKEHOKXz7WI09rUJMd4kJHh8/NDr1KP8/5erbjJ6tWsBznftqhH6tTZ/bZfcWfdvi+
 2fAA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

It is valid to announce an address with the ID0, the in-kernel PM allows
to do that when re-announcing the initial IP address after having been
deleted.

So no need to have such exception. With the commit "mptcp: pm:
userspace: properly handle the ID0 case", the initial ID0 address is
present in the local addr list: if the ID is set to 0, but the address
doesn't match with the existing one, an error will be returned by
mptcp_userspace_pm_append_new_local_addr(). Note that this patch depends
on the one mentioned above.

Note that once removed, the ID0 entry could be replaced by another IP
address. The RFC8684 doesn't specify this specific case with ID0, but it
says [1]: "A host wishing to replace an existing Address ID MUST first
remove the existing one". In these unclear conditions, better to let the
responsibility to the userspace daemon to pick the same IP or another
one, similar to what was in place before.

Fixes: 9ab4807c84a4 ("mptcp: netlink: Add MPTCP_PM_CMD_ANNOUNCE")
Link: https://datatracker.ietf.org/doc/html/rfc8684#section-3.4.1-13 [1]
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
sashiko: check the next patches before pointing at existing issues.
Not handled: no ID0 entry when announcing before the "created" event, or
when its allocation failed: only with a misbehaving daemon or in memory
pressure, and only for this connection.
v2: Add note about re-using the ID0 with another address (Sashiko)
v5:
 - Moved after "no ID0 exception for RM_ADDR", for the bisection.
   (Clashiko)
 - Name the patch it depends on, for the backports. (Sashiko)
---
 net/mptcp/pm_userspace.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index caaba143f8e4..1e20d3b1faab 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -241,12 +241,6 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
 	if (err < 0)
 		goto announce_err;
 
-	if (addr_val.addr.id == 0) {
-		NL_SET_ERR_MSG_ATTR(info->extack, addr, "invalid addr id");
-		err = -EINVAL;
-		goto announce_err;
-	}
-
 	if (!(addr_val.flags & MPTCP_PM_ADDR_FLAG_SIGNAL)) {
 		NL_SET_ERR_MSG_ATTR(info->extack, addr, "invalid addr flags");
 		err = -EINVAL;

-- 
2.55.0

