Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616783;
	b=SnKgmqpHR8OuYEV5sK+E1pxX2UclRIxEe5xn1nVH1bMJ1zd51/As4appue3mCteKlQUW
	 jdFfv6auXkhVjNBo/6HH/xVtZaXZMiCHxjJn1nzXqclg9BFaiwSgOWzgaeMDZ3v2yLVar
	 OA45pnHzcZoaROC5NJEtfOCP8kNdHG7IXEjI36LRRybd+TIlNM6uYyKd/zqRcLhjtVAn7
	 A18iCyCNuZ6R3fXbzmn5xiVJAgay+65+en5Jlv/05GxEZ42ISUIi3eE9Xyj/NqyE202Y3
	 N+jgy3cv8HzO63NoGyqKL8I1NdmC05om6qIYiIFPo4WEg3c5IDdgGElFrM5Ug6ZvanQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616783;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=PymnPiJN6YCreFab5rhR+d/uoqEPBS11cEP7aTNRYNM=;
	b=UWSl2JCJBGdhG07AsHQtneW46Si5EACy9t25cfxaBZVdO/XcNQ36skpOMndzTL2JBGmW
	 3LllrRwTrPi8Mtoz5UgBUSnuDW8uZU0pkRx28sqB84F4pRDyZYig00jrcTwvwGdYckWEQ
	 lBS/CQVVyZg6wtoNb2awtuwbR5wWr3M8IQjkTPi2fhEgpipKpKGhH2S9hthPwja0DDqvh
	 5D+XDLQ0xRGpgzRzdlybDoyF/Ne2dcsxENxn7WFxUkl/dF1ux+04ut5GrmFY60J1LoYAU
	 0MWm7W2AaFV3b2NpiuMWMV4BiYabxlkv+v2R8fuijJlUyAZDsjmyVUKTtsHsbJQHvvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jJdO8J2R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA52A606A33F
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 17:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jJdO8J2R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 321F41F000DD;
	Fri, 18 Dec 2026 17:59:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616783;
	bh=PymnPiJN6YCreFab5rhR+d/uoqEPBS11cEP7aTNRYNM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jJdO8J2RV/UJTzBowiG8h+af6wCl9CIUwOa9zy7mgjVdgV51x2fL3Ny2Crf8nOY00
	 bhqJJeH3AcBOovls5c4Ci90f7UndbF3GVG4WLkwbHGZUH9zLH7xTVX0Ee4qrmsk6So
	 WFY6l7AjdYDjyxVxPYQusLaJzlt2IoOGDYrbbk+bTS63khIHcUMBCA+nyk5h/4jo+k
	 Ojm7Q1tW4640+NlYi37SQ+FL6qbjnE07Pmq7Cx2zOANoAZuG5JCVcunx7+oHOz3GqZ
	 k/iNrOIgVZ5leV8Fn4cSrOT587jZIx5bdfKxd/djtxmgFJjZgf3b5TPkpzAx7sLmw/
	 PxVi7p59lr7qw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 18 Dec 2026 18:58:20 +0100
Subject: [PATCH mptcp-net v6 07/15] mptcp: pm: userspace: allow announcing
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
Message-Id: <20261218-mptcp-pm-userspace-id0-case-v6-7-97023dab5c3e@kernel.org>
References: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
In-Reply-To: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2558; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=ArZSM3kMDgXdb+4lbIZXAyJXptHF33PHuF6hSVGU1W0=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJVSxrNY/69Kj4wcbutxAL3c8qfnSfrPVmRs3Of6t6G5
 T0H2N/ldZSyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAExEeTbDPw21V6ciM2R6ZQSn
 OE7+Evh3l856bt95n4XPTV7/4PGJhvMM/x1OHPQr4O+wdTwsJnXqzhEGNqMrbe1bV3kUxU50fX1
 5CisA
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

The same applies when there is no ID0 entry yet, because the daemon did
not wait for the "created" event, or when its allocation failed, in
memory pressure: the kernel cannot tell the difference with an entry
that has been removed.

Fixes: 9ab4807c84a4 ("mptcp: netlink: Add MPTCP_PM_CMD_ANNOUNCE")
Link: https://datatracker.ietf.org/doc/html/rfc8684#section-3.4.1-13 [1]
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
sashiko: check the next patches before pointing at existing issues.
The flags of a known entry are not updated when it is announced: same
with the other IDs, MPTCP_PM_CMD_SET_FLAGS is there for that.
v2: Add note about re-using the ID0 with another address (Sashiko)
v5:
 - Moved after "no ID0 exception for RM_ADDR", for the bisection.
   (Clashiko)
 - Name the patch it depends on, for the backports. (Sashiko)
v6: describe the cases of a missing ID0 entry. (Clashiko)
---
 net/mptcp/pm_userspace.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index 927b7605c81d..fa9ceecd0b3a 100644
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

