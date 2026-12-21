Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851152;
	b=Z3WdOBOww0rpf/gs6mw8053K6pEtMxodKxKZggpT2WjjmNoAsguYZ7DlWQA3/wzc78Sr
	 QPPpvFQAHPxujO/cfaotn5wnGJcNa3cVYvlq06CAA2e/P8s8LZnrbpEVlZzssJumMPf9n
	 HhCtfyNno7ftIG3jIhJfD1Cqjn+JsdzguTydfNqHU7UCWxXmS1j7qX94MroWZmCbdm3Cm
	 k0MUivEWI9cTIKu0+FV6VDxe6QDYzMHE7lU16MoSqi1iLmlj48wMBe+ChgZIYQvDalCYv
	 ZdH19Pfe4JV/YgOw0KBRqT7Q1x6ziFupUUR4JPBQ3daf9HJGf3ufNiZTAVyUc3zgyhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851152;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=VaKWfGAo/ARCGJzl1j6Nu7Mp1L/UMR941nA1TYpAMlA=;
	b=RIn3nsj3KI3LL2G+7Gc33zhXpey6JZE5xJk5fJT2MTE6AEVLRep/pUqfSC6N0fu0vXMv
	 SNd1Dnebuau4evhZ7Gjn6HvCAJoJFNojeOZaXaefBSamOgFL5+ZlmiGw9AlfXEpc8OVH2
	 zyMI5g8sw1q5rcJxiB6vAriVj76BlSMxOr02Sd2I2qmGUo6o8jFtthTOc6B22mYGoX2mV
	 QCRHhqapcG8aE7bOHWSX245hSkb3YU6g2xdpaBcWNob4DF2vr6xQ68uRliwjnLY0kyKLc
	 qACRv5y20hFd3IEHAfCyFomkrHz6cVQw5KBQOVNyZ9E2FfchLiKUI+CHwldqfaPPwpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IUS6UtDJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F2C606A683
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 11:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IUS6UtDJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0EF31F008B5;
	Mon, 21 Dec 2026 11:05:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851152;
	bh=VaKWfGAo/ARCGJzl1j6Nu7Mp1L/UMR941nA1TYpAMlA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=IUS6UtDJ73/QzBNRierRN3dtIj7WjzN9CJK5KceP+pKkPDjojSla5yugc9ohAOGd9
	 9A/StaYNNbKuFl6PtgInEvpFypLwgWtcE9CH45Pib2BR9ExmcdjB0keMZL3r6Ch3l3
	 H3eZVYzfizBOJ34A2lvdFe4LcsJ+Rbx235SUEc+O/73avoMIvaopnKwlIIr+o+G3mU
	 iuKmpijnjBypte2mc3YGo9jazLnDemw0/m8vsQqoS/0foYF3oEBY492Cfpub7pgap1
	 n43hdDwo2/9R1bP80r5P5QuGT5epafhP6YC/6p1KSC7OOECJAwT3UKn/pqIqwkDuDe
	 nKvxt1o+2VjBw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 21 Dec 2026 12:05:25 +0100
Subject: [PATCH mptcp-net v7 07/15] mptcp: pm: userspace: allow announcing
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
Message-Id: <20261221-mptcp-pm-userspace-id0-case-v7-7-afe925038cce@kernel.org>
References: <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
In-Reply-To: <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2890; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=SNUeKJ29rH4l/+THnZ6C2tibWBdKVd2bC2H83caMh1g=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLI1OZgO/vYsYA39P5VRZu6XW2GTdhTNezdDN6k9esfhM
 J6VTWHNHaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABM5y8vwV+zgcdHpd9c+ys7e
 cqUmren5z3pZuUkB3J4beBdLCklyyzIyLHnScXbKehNfy80nd33W9LC7Mtk6j823Ub1LYlagTdU
 KTgA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

It is valid to announce an address with the ID0, the in-kernel PM allows
to do that when re-announcing the initial IP address after having been
deleted.

So no need to have such exception. With the commit "mptcp: pm:
userspace: properly handle the ID0 case", the initial ID0 address is
present in the local addr list: if the ID is set to 0, but the address
or port doesn't match with the existing one, an error will be returned
by mptcp_userspace_pm_append_new_local_addr().

Note that this patch depends on the one mentioned above, and on "mptcp:
pm: userspace: no ID0 exception for RM_ADDR", to completely remove the
announced address.

Note that once removed, the ID0 entry could be replaced by another IP
address. The RFC8684 doesn't specify this specific case with ID0, but it
says [1]: "A host wishing to replace an existing Address ID MUST first
remove the existing one". In these unclear conditions, better to let the
responsibility to the userspace daemon to pick the same IP or another
one, similar to what was in place before.

The same applies when there is no ID0 entry yet, because the daemon did
not wait for the "created" event, or when its allocation failed, in
memory pressure: the kernel cannot tell the difference with an entry
that has been removed. In the first case, the address announced by the
daemon is then kept for the ID0 when the connection is created.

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
v7: describe what happens to an ID0 entry added before the "created"
    event. (Clashiko, Sashiko)
---
 net/mptcp/pm_userspace.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index b2f36daf1616..d7fe6b15fcf6 100644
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

