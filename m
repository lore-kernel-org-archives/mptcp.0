Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655757;
	b=DHv44A+cS7hJ60Ykx6JmiRQI0BgYRIoTKd/Mwg4blB9HrSIsbJDyPh9RF6VvCC0bXguJ
	 U30i+eAJJ6Od1P8r/mh4h9bFj1+LpNFZ5oMoYMl+grBTMssBsAYPLESI4TtVJzVbdobvj
	 T7txF0UWs7vL4OJzDECh65WcZhWCmDc/bGrwnk2hUtMhVdXGgHtC2bXUhBXcRWRTdU2bN
	 NMsLXVLJjP2YUSQV0+r+f5vTz8QPRHhfmBRUeuZjT7CEWR+uG7ob98vhwREn4wHWYF0T0
	 argVg5O1kPBqo/L4tfaZ4LSIDPYc1EdDFQqPSzfnCfNssT6WbCIndlS5UyLb0g65aKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655757;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=5E63+LeWsv47PHGySj3AheXBtxFC8rtQIZavUIPiYf8=;
	b=jEMZgfWLmMHoXwzLdXn7QD5AwJiXuWzAnX+reQ+kr1GVlNXWSRLkq4Crdmmr5nv2gooS
	 p5uDLctSK/+y5lYYZWW2pI9shqDX//jowhJsX2PTU5Vd/2fne0LeE2QZLZKejmIilME87
	 A5tyZsouhyQzkUWlkuloK0Fq9HMq/BnNYUiPgeMrz0YVXVN5r4Zz813ICUyjvmEhXOHzh
	 PmxHb2vTpcPIj7KEV+Qdz/UHmoLIpM09UZJnC479qmZa80LKnZ7WdROrBCIGsJjGxmIFD
	 wIWQ6ZmIBfjncSY91oRQCw1K22MOU7coV260zgCFtesnPATvkg26V4GQdz2MqSFzDgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Px+sKAtp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C41606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:35:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Px+sKAtp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 116B71F000C2;
	Wed, 30 Dec 2026 18:35:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798655756;
	bh=5E63+LeWsv47PHGySj3AheXBtxFC8rtQIZavUIPiYf8=;
	h=From:Subject:Date:To:Cc;
	b=Px+sKAtpP8i+dRMPW4qr320KHdSgPbbUrncNYw15lHNTBRJmlg0IuPKByTEfGDtzg
	 Ug2wroOH7fwlKVUrJ7ixhCPZwUt5okHYyR/ckLF4EdQQv7CfYDkmySCQf6CccscXBI
	 LHOa0P6uqJ8sPz+hKh3gDMpZg3Ah2JL+M2wdneKUsCPhqSQsVjCbCTxdkHM6+ArY0R
	 zDoSHwr8YLbS4T2kMcB2Lm8fWifob5g4sw3RnL4Tc8hQgLInHiHCtZIAI8HBhJ0hiQ
	 gcXzT/vfIvCHeZVEBH0pWVuXSjsrjqyS3a9IyEqg5sZgFGeDMNQJfr/03pyeGEIp5L
	 G6GZBawf1Io8w==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Subject: [PATCH mptcp-net mptcp-next v9 00/13] mptcp: reset fully_estab
 after fallback & reject MPJ earlier
Date: Wed, 30 Dec 2026 19:35:29 +0100
Message-Id: <20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XRwW7DIAwA0F+pOI8JGwJhp/3HtEMA06br0opkU
 asq/z6SSlumCO2Ghf1sy3fWU2qpZy+7O0s0tn177nJgn3bMH5puT7wNOWYoUIsaFP+8DP7CE/U
 05PeRU5NONx68N0EFiyFalmsviWJ7Xdw39ijp6Dqw98df/+WO5IcZnrMPbT+c020ZYoSl5p9+I
 3DBpW9kzopWGfX6Qamj0/M57ZcmI/4wIKQoMZgZKyKAlRZRyw0jfxmEqsTIzFTgvNPGkzdxw6g
 1Y0qMykwDBkgHjy76DVOtGCwuVWXGR0KroQ4N4obRawZKjM5MaJRQlapDTbBhzJqRJcZkxqE2l
 YtaSdxeql4ztsTU86WMhTwIGonuDzNN0zfl4eSpygIAAA==
X-Change-ID: 20260814-mptcp-reset-mpj-early-dcc7d4d92df9
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8358; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=/E4UPNlcCSCOHtE7hk8jKhol3zr2JUY0L8iaCZMIYqA=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJN/Zmqaw8weyU8Z1gzfcny3SvUN2T9rxaZeauweZV/y
 quGLf1JHaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABOxVGBkWPf0/8e97+9d/Nqv
 XKeWYFLjwBKUd8K+7oDfbbmoMCs7Loa/YrJOBhFuE3+1uDhPeuly72HJBI1AJgtOR668n1MsN9z
 nBwA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

Bailing out early when we can: reset the fully established when a
fallback is done, then reject the MPJ earlier, and finally stop
processing connections early with the in-kernel PM. Plus one refactoring
patch.

Patch 1 is a fix for -net, for an issue found while reviewing patch 13:
an ADD_ADDR received out of order, before being fully established, was
echoed, but never used. A fix for v5.9.

Patch 2 is also a fix for -net, for an issue found while reviewing patch
1: with the C-flag, no subflows were created if a 'subflow' endpoint was
also a 'signal' one. A fix for v6.18.

Patch 3 is the last fix for -net, for an issue found while reviewing
patch 12: with SYN cookies, on servers with a lot of connections, new
clients could be connected, but stuck. A fix for v5.9.

Patches 4-7 are also fixes, but not urgent, for issues found during the
reviews:

- Patch 4: a peer could use all the address IDs with MP_JOINs rejected
  because of their port. A fix for v5.12.

- Patch 5: the retransmission timer of a pending ADD_ADDR was not
  stopped after a fallback. A fix for v5.18.

- Patch 6: an endpoint added before a connection is fully established
  was not always used by this connection. A fix for v5.12.

- Patch 7: when a socket is disconnected, then reused, while the
  endpoints are being modified, the change could be applied to the next
  connection, and break it. A fix for v5.17.

Patch 8 is linked to patch 3: not to fall back to TCP when it can be
avoided.

Maybe the ninth patch should be backported? Eventually the tenth,
eleventh and thirteenth ones if we find related issues? (That's why I
put the refactoring patch after.)

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Changes in v9:
- Patch 1: the ADD_ADDR is now used once fully established, instead of
  only being echoed: new title and commit message. (Clashiko)
- Patch 2: new, for -net, for a pre-existing issue spotted by Clashiko:
  'signal' + 'subflow' endpoint with the C-flag.
- Patch 3: now for the ACK: fall back to TCP, instead of dropping it. The
  check done with the SYN is in patch 8, for -next. (Clashiko)
- Patch 4: new, for a pre-existing issue spotted by Clashiko: address ID
  used by a rejected MPJ.
- Patch 6: new, for a pre-existing issue found when checking comments
  about patch 13: endpoints added before being fully established.
- Patch 7: moved here, as it no longer depends on patch 13.
- Patch 9: the comment in pm_kernel.c is no longer modified. (Clashiko)
- Patch 10: no longer reject the MPJ earlier when the limit is reached:
  subflows being replaced by new ones were rejected. (Clashiko)
- Patch 11: simplified accordingly.
- Patch 12: a pure refactoring, thanks to patch 4.
- Patch 13: the endpoints are now looked at once fully established, not
  to lose a change of the backup flag. (Clashiko, Sashiko)
- Patches 1, 5, 7, 9, 11: notes about what is not handled.
- Link to v8: https://patch.msgid.link/20261229-mptcp-reset-mpj-early-v8-0-97918e12732b@kernel.org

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
Matthieu Baerts (NGI0) (13):
      [mptcp-net] mptcp: pm: kernel: fix ADD_ADDR before fully estab
      [mptcp-net] mptcp: pm: kernel: C-flag: use announced endp
      [mptcp-net] mptcp: syncookies: fall back if token is refused
      mptcp: check MP_JOIN port before getting an ID
      mptcp: pm: stop ADD_ADDR rtx after a fallback
      mptcp: pm: kernel: use endp added before fully estab
      mptcp: pm: kernel: no cmd after a disconnect
      mptcp: syncookies: retry if token bucket is full
      mptcp: no longer fully_established after a fallback
      mptcp: reject MP_JOIN earlier
      selftests: mptcp: join: adapt to MPJ rejected earlier
      mptcp: subflow: split subflow_check_req()
      mptcp: pm: kernel: skip not fully established msk

 net/mptcp/mib.c                                 |   1 +
 net/mptcp/mib.h                                 |   5 +-
 net/mptcp/pm.c                                  |   4 +-
 net/mptcp/pm_kernel.c                           | 119 ++++++++----
 net/mptcp/protocol.c                            |   3 +-
 net/mptcp/protocol.h                            |   5 +-
 net/mptcp/subflow.c                             | 238 +++++++++++++-----------
 net/mptcp/token.c                               |  23 ++-
 tools/testing/selftests/net/mptcp/mptcp_join.sh |  28 ++-
 9 files changed, 266 insertions(+), 160 deletions(-)
---
base-commit: b9ec3d23740e087b79ac413204ba95bdd168c478
change-id: 20260814-mptcp-reset-mpj-early-dcc7d4d92df9

Best regards,
--  
Matthieu Baerts (NGI0) <matttbe@kernel.org>

