Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546443;
	b=mTtTiGpUqGwCy3CmO77/Wl1uHsfFdGbuDpaRUTexxaAXL9dG3zpIRsmxgLJwpzriZBM/
	 ODPhXKIVBdDv15bRARs84ASLYtfJWpR+JaQWErG/RPXKXA16pGmK0zdZtnXBo++0YOQQY
	 ArTmzOk1/WPiF1ntvq5tdx2JwroH2u6z14yJ2ayJ+vmYR0f4H8zomaMcMekjSJ1A1lndK
	 99SGsbk4wXds5UbMm5o7PIF7OEfd3MoSIPrprAum7XkOEWIgSth8U1egCu70B7Kjmjtwk
	 WnWSMq5kD6E6rvIDaXz+O2rTFS6EEhFjLWd+BlAkQ54MIys0or0rPFBGwTvOd2q21Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546443;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/RfDAKkAIaklpJNVWdhpOhN4yHL/ZsxU6PiIlPskbGk=;
	b=5XjcMXHRgeXq3dj0/p7nYb1YjUCQ0r15T4HHnjZFk/eC1OXrrBW2HvDIPhlvZTSpO7fU
	 4Xu0B46dX2YcNj9ZndkBaE1RLR+QC+DBijm+1hFfA8oO9FpW/zrf9uPZWA1uiMY3Kfeh2
	 V0OjKFrCMBT88TgFVqNLJaqoX474DOgWoyfItcCwhMzUdwMA0jrocP7PCSpmHJqxHaOPk
	 p9JmsBVztln/A4dzGnXG/ACnkUdJ4XD/uw55jashYGAlyp5PoFxw5Ph+oEHCMyLgm3+M4
	 iuQhZ8Y+TSmwkcKw7T881xK+jgHb/JViCAMMVzN5KO3VvJxBVA2YzeaZMm3XTsAk07Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ELdukYC0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0845B606A31F
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 12:14:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ELdukYC0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22A641F000D9;
	Tue, 29 Dec 2026 12:14:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546442;
	bh=/RfDAKkAIaklpJNVWdhpOhN4yHL/ZsxU6PiIlPskbGk=;
	h=From:Subject:Date:To:Cc;
	b=ELdukYC07ORgZFjNA80cSFS0sreB8ZpNunYe08OYAgSt3iL8Czw53O3bE5X+8flHp
	 Vjp8cwVV7zW8fzQv3FZL1a+beBORAfGQ2v6ZtW6RNNpQ7+2iUTFrdfWlDaPyZpIPFC
	 xV/cc5CHP3osQ27bzzNataIFvFyeRts4+8NEGiJDMdN8CuXZYRxgd9676rUfn13oMw
	 EoU0yxkfjhrsHc+za0pFjCEjI9VfTN9S+9j8W63BYv14jzlTNewjHXVldoQT/AGj9H
	 UKkP0PsbB6n9MlxEWD7daEnh6BOR2yCRvvcN3fis8iKuoLEl3GR+m7mgDhZgHiM2n6
	 jxilyqMeCpdCg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Subject: [PATCH mptcp-net mptcp-next v8 0/9] mptcp: reset fully_estab after
 fallback & reject MPJ earlier
Date: Tue, 29 Dec 2026 13:12:20 +0100
Message-Id: <20261229-mptcp-reset-mpj-early-v8-0-97918e12732b@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAKWjM2sC/4XRzW7DIAwH8FepOI8Jm6+w095j2iGAadN1SUSyq
 FXVdx9NpS1TFO2Ghf8/G3FlA+WGBvayu7JMUzM0XVuK6mnHwqFu98SbWGqGAo2oQPHPfgw9zzT
 QWM5HTnU+XXgMwUYVHcbkWMn2mVJznt039oi0dB7Z++Nu+PJHCuMdvncfmmHs8mVeYoI588+8C
 bjgMtSydCWnrHr9oNzS6bnL+3nIhD8MCCm2GCyMEwnASYdo5IqRvwyC3mJkYTT44I0NFGxaMWr
 J2C1GFaYGC2RiQJ/CitELBjcfpQsTEqEzUMUaccWYJQNbjClMrJVQWlWxIlgxdsnILcYWxqOx2
 iejJP79qdvt9g1Tn22FgwIAAA==
X-Change-ID: 20260814-mptcp-reset-mpj-early-dcc7d4d92df9
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=6355; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=NJWRxPGvj5pcc0WtXruMk1deE44lZJIw43U5JD3hF+0=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNlzB8y720b8qrpm1BHxy1BC+1Z0VI951Tn2f3fMfyv
 eYv0g7rdpSyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAEzEJIKR4dBPBa//Ux5oHLZf
 pdyl0OHis3rF+8Xx9l9kOrpm9N/mFWX4p9z47wSXsvPnB1dPFYZxNhprP13J7pS/z6yIX2m6a9N
 FXgA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

Bailing out early when we can: reset the fully established when a
fallback is done, then reject the MPJ earlier, and finally stop
processing connections early with the in-kernel PM. Plus one refactoring
patch.

Patch 1 is a fix for -net, for an issue found while reviewing patch 8:
endpoints could be marked as used when receiving an ADD_ADDR out of
order, before being fully established. A fix for v6.18.

Patch 2 is also a fix for -net, for an issue found while reviewing patch
7: with SYN cookies, on servers with a lot of connections, new clients
could be connected, but stuck. A fix for v5.9.

Patch 3 is a fix for an issue found while reviewing patch 8: the
retransmission timer of a pending ADD_ADDR was not stopped after a
fallback. A non-urgent fix for v5.18.

Patch 9 is a fix for a race found while reviewing patch 8, and based on
it: when a socket is disconnected, then reused, while the endpoints are
being modified, the change could be applied to the next connection, and
break it. A non-urgent fix for v5.17.

Maybe the fourth patch should be backported? Eventually the fifth, sixth
and eighth ones if we find related issues? (That's why I put the
refactoring patch after.)

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Changes in v8:
- Rebased on top of "mptcp: pm: ADD_ADDR rtx: always stop the timer
  before freeing": patch 3 depends on it. (Clashiko, Sashiko)
- Patch 1: more accurate comment and commit message. (Clashiko)
- Patch 2: new, for -net, for an issue spotted by Clashiko: SYN cookies
  with a lot of connections.
- Patches 4-5, 7-8: comments, commit messages and notes. (Clashiko)
- Patch 6: only tolerate extra SYN+ACK with SYN cookies on older
  kernels. (Clashiko)
- Patch 9: use a new helper in all the loops, also checking the type of
  PM: the previous patch 9 is no longer needed. (Clashiko, Sashiko)
- Link to v7: https://patch.msgid.link/20261223-mptcp-reset-mpj-early-v7-0-b2675bf64324@kernel.org

Changes in v7:
- Patch 1: still look at the endpoint linked to the initial subflow,
  e.g. to send an MP_PRIO. (Clashiko)
- Patch 2: new, for an issue spotted by Clashiko: the ADD_ADDR timer not
  stopped after a fallback.
- Patch 7: commit message: the ADD_ADDR timer is now stopped by patch 2,
  and a note about the memory barrier. (Clashiko)
- Patch 8: also skip the next connection if it is already established.
  (Clashiko)
- Link to v6: https://patch.msgid.link/20261221-mptcp-reset-mpj-early-v6-0-da404548d8e1@kernel.org

Changes in v6:
- Patch 1: also skip half-closed connections. (Clashiko)
- Patch 2: notes for the other comments. (Clashiko, Sashiko)
- Patch 6: commit message: why the lockless check, without memory
  barrier, is OK. (Clashiko)
- Patch 7: new, for an issue spotted by Sashiko: an RM_ADDR sent with
  the next connection after a disconnect.
- Link to v5: https://patch.msgid.link/20261220-mptcp-reset-mpj-early-v5-0-cfe29618da22@kernel.org

Changes in v5:
- Patch 1: new, for -net, for an issue spotted by Clashiko: endpoints
  marked as used when an ADD_ADDR is received before being fully
  established.
- Patch 3: commit message and MIB description: MPJoinRejected is now
  only used after the SYN+ACK. (Clashiko)
- Patch 6: commit message: no endpoints marked as used before being
  fully established, the ID 0 removal is not done later, and the
  pending ADD_ADDR after a fallback (Clashiko). Also mention that the
  connection is no longer closed when removing the ID 0 endpoint after
  a fallback.
- Link to v4: https://patch.msgid.link/20261217-mptcp-reset-mpj-early-v4-0-a171e6dc2bfc@kernel.org

Changes in v4:
- Patch 1: commit msg: the visible effects, and updated comments.
  (Clashiko)
- Patch 2: the selftests are now in patch 3 (Geliang), and comments: the
  checks done later, and the not fully established case. (Clashiko)
- Patch 3: new, split from patch 2 (Geliang), and only tolerate joins
  rejected after the SYN+ACK when other joins are accepted, the only
  racy case. (Sashiko)
- Patch 5: mention the ID 0 endpoint removal case (Paolo), and a note
  for the other comments from Sashiko and Clashiko.
- Link to v3: https://patch.msgid.link/20261215-mptcp-reset-mpj-early-v3-0-51bcb67cec7f@kernel.org

Changes in v3:
- Patch 2: selftests: support joins rejected after the SYN+ACK, the
  early check being racy (Clashiko), and mention the not fully
  established case (Sashiko).
- Patch 3: keep the original order of the checks. (Clashiko)
- Patch 4: no longer change the check when adding endpoints, and reword
  the commit message. (Clashiko)
- Link to v2: https://patch.msgid.link/20261030-mptcp-reset-mpj-early-v2-0-90f119392263@kernel.org

Changes in v2:
- patch 2: why the new racy check is OK, +ed, support old kernels & synC
- patch 3: new
- patch 4: safer approach
- patch 5: new
- Link to v1: https://patch.msgid.link/20260814-mptcp-reset-mpj-early-v1-0-3ca3260f9474@kernel.org

---
Matthieu Baerts (NGI0) (9):
      [mptcp-net] mptcp: pm: kernel: no endp used before fully estab
      [mptcp-net] mptcp: syncookies: retry if token bucket is full
      mptcp: pm: stop ADD_ADDR rtx after a fallback
      mptcp: no longer fully_established after a fallback
      mptcp: reject MP_JOIN earlier
      selftests: mptcp: join: adapt to MPJ rejected earlier
      mptcp: subflow: split subflow_check_req()
      mptcp: pm: kernel: skip not fully established msk
      mptcp: pm: kernel: no cmd after a disconnect

 net/mptcp/mib.c                                 |   1 +
 net/mptcp/mib.h                                 |   5 +-
 net/mptcp/pm.c                                  |   4 +-
 net/mptcp/pm_kernel.c                           |  47 +++--
 net/mptcp/protocol.c                            |   3 +-
 net/mptcp/subflow.c                             | 218 +++++++++++++-----------
 net/mptcp/token.c                               |  12 +-
 tools/testing/selftests/net/mptcp/mptcp_join.sh |  49 ++++--
 8 files changed, 208 insertions(+), 131 deletions(-)
---
base-commit: 0b79676b069cb238ba956778ea69024230a7a5e5
base-tree: https://github.com/multipath-tcp/mptcp_net-next.git t/upstream
change-id: 20260814-mptcp-reset-mpj-early-dcc7d4d92df9

Best regards,
--  
Matthieu Baerts (NGI0) <matttbe@kernel.org>

