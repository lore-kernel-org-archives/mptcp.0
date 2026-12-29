Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546075;
	b=w9VR2hm4xGOFwTuH8A5JQccqpEZ1Yx+1CjaqFH8cblMa1m+O9Ww8YIbBaw04n31uSqd8
	 /nijsfm56WD1qiwCYekgoYWUIbARlJMNoGoCWGYFjq46p4GrjjanDL5HKGCwQ+8XStMU7
	 QrJDL6eZxou+hK7cj1nINyZYn15hJkWoh+c3sHd/fDVCfc2xjNCG/lwao39P5Dd/WD9Si
	 ScdfsU+w570qO1S7CKaFgCbzx66x+qyVL073pQHE2V4GO8/sJn9OyXWfQo28IIHpWre9s
	 JItHPYoVNkbwOucwvRUYaISdwmF//n+8716l8LSlqPtuqKbGJ6uSfX0htCZIOD17woA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546075;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=GKShcv/ee8d3NcnkW7yyqrfgFLdxcuEUUxqeOCWyuYM=;
	b=OPiPJuX/fr6+JEpE7ySn4okRBz/HbiFBlA4im0KH8AQLBbQNJc+yNP6tmKNLlkUsvXY5
	 bZB+e/u+mRlv+3dMUqJ3zPm9H9l5k3YLq8USoOSSpzcRawje6mY41K9MBov6uXu23QHnT
	 3EsH+PTJlXd0WPRo20Si1vjgCUe8nbEoeZmGvYSVeBSgRNaZ91Z48QjdNTlH5HdzqacXW
	 BBa7SMmfjtSdSYZL0XJinIqHMpoe4uVZHfdCe2c0QkV3I6rUj6NXH5MB8iU4U+K5MKvIh
	 /4zaDSe16FmHV6UbSm8z3lF4QWbdn9U61nD57wMR8wucplQsU+E3wg9mj1kUCTDE3Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hcBDt16y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 588E3606A330
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 12:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hcBDt16y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 609A11F000DC;
	Tue, 29 Dec 2026 12:07:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546075;
	bh=GKShcv/ee8d3NcnkW7yyqrfgFLdxcuEUUxqeOCWyuYM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=hcBDt16ysDBhheAgTeyFcT/cmdZsVjiJW7T2sL8pYNUFS6nezDzv06g8itHcSjG5r
	 vATws9lxc2zrJSUzbWPw8HHz45ijeXYEvaZDImGcIeOl1cZt8m40KLX3JGINZ47RnN
	 apz41e7Gr8I9t+IioI/Bf+U02B40BizN6B7hjNFsXY6qYOHSAi5Uo+C8C+Jix5YrMd
	 HCRC/T10VEm/WC6ZAGjf931IT7y6iiMhksbS0UU+i2UK20FO0uNdfD1GrlPbCD31Ah
	 AfaU/VukLIcHk5k5UP50nRBXutUiLPE4V6M9PbSzJFVapibDh3M16ea4WyqXQJJ5cY
	 nLpwM+ZRiDBbw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 29 Dec 2026 13:06:16 +0100
Subject: [PATCH mptcp-next mptcp-net v10 11/19] mptcp: pm: userspace:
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
Message-Id: <20261229-mptcp-pm-userspace-id0-case-v10-11-446ff86ebfbd@kernel.org>
References: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
In-Reply-To: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Gang Yan <gang.yan@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2207; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=TbJTWPiYjzUkb8unLnsTUu0pVBfDfg8iOIr7HxAJCDk=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNF3Wpls6affaVYnt5k9mjLy1sPysZT+r0Z/9+Nu/PW
 Z8jH2/96ChlYRDjYpAVU2SRbovMn/m8irfEy88CZg4rE8gQBi5OAZhI8nJGhsOylRZOTk99ZBpO
 /Jhz3cE9ae+HZZ3vd6Y9LE6ytG1e0c7IcM/Ac5L5GjFDz49aBaffi7ELPy1+kHO+6nqvxrW8wFh
 9bgA=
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
index edc68371edf8..759a054ef519 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -364,6 +364,8 @@ int mptcp_pm_nl_remove_doit(struct sk_buff *skb, struct genl_info *info)
 	}
 
 	list_del_rcu(&match->list);
+	if (!is_init_id0(match))
+		msk->pm.local_addr_used--;
 	spin_unlock_bh(&msk->pm.lock);
 
 	mptcp_userspace_pm_remove_addr_entry(msk, match);

-- 
2.55.0

