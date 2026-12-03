Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316508;
	b=Sw5Lw/ED4GEd6HZALoTrgB/Qd9Ln00oK+GaNVZ3sv5MrDfjBacwXJL4Yo1T+EZbmkYug
	 P3YOErATtw4RBAl7jUaZdZD7UcCnpk1GOLAKJE1gM7DpkqnFwQsbhp5xAFni4H+t1DSjY
	 7BQVw5Dbfb3duIPbrJoeVYrSJgGyS1s2PJamRWqY2e0bVfNfqHDdqmhwKvQS+yJx9zP8o
	 qm8mwxz2nvE+6NG7O+CmUwhsiynuWl4m83RvRg/qkZM5Ture2q0Tu/w1Q+2EFj9YLQq4p
	 QW0A5xKRN9k7rfO4JPLNyzNTU7urp2YZIpb3/xniDKI0LcKm/qZmdSpO6YE8TKqYt5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316508;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qHPfPCjg1Nlh4/oPty5LjfVoiRSZeUV0sHbPqSDNypI=;
	b=dHU1areLzkTu5JyaU1pp6bkmiuqwrN+tihYZAY5PbyaG6C4Yu1b5qOrnYfs7ZtMoTDvF
	 +MD7syW9tVg2ID4zxKs1UJZT2ExqeQft4euNgAm99NDIfIct+5xmi0AhcXpgFsvV/XYV4
	 uPwAOVhZlvNIcR1v3HndFUE333Id6+W8VsJthY7Yjbt3bOz0gHrE6CzMn+cocsqEHjhgD
	 kCx9pK6u4DzPWaG+XsQl5ZaGhhcR7ixIQoUiDrKW45390hFtsBQvw52hDCF7BofY/y1HU
	 95JvPrxujq5W+0GE0Rp422z24bIGqO9CCKzHj0lVot3+mK+AfZRweW5aC8tGKI53uUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=acQoGFzJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C4C0606A322
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 16:48:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=acQoGFzJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46B571F00893;
	Thu,  3 Dec 2026 16:48:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316508;
	bh=qHPfPCjg1Nlh4/oPty5LjfVoiRSZeUV0sHbPqSDNypI=;
	h=From:Subject:Date:To:Cc;
	b=acQoGFzJ8A/13WOUiM5ulEzd3PHIJ6s1u2ED5kTXvHdwXc+h2SF4zN1bPJR3riU8y
	 AAm5WwyGLyEEpuxFeDrnYb97d+gLqLaCnzjrBT6Xb4Ff9KpHIBhZ9nR4B6CwnAqxCo
	 mBssIa9PUn96FrdKv/4HvcGBbG+NSKsB64DYkYnRnIp3ho+W05lwz2O1UEYBsCZoS1
	 B9tojpdvQCf3PK3NB7uOlzt/pqnPCJaRe95L4+wAxrUw/Qqqt2sWtEd7r37nfRpm+p
	 CO1wZO0MSbC/VRTLRetzg022c3GnOEzZz0LiFZ7MC3Nmb1RPqOPygM5laiE1j3mdDZ
	 G6pyNi2un+VQA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Subject: [PATCH mptcp-net v7 0/6] mptcp: fixes for SIOCINQ
Date: Thu, 03 Dec 2026 17:48:14 +0100
Message-Id: <20261203-mptcp-fixes-for-siocinq-v7-0-e6d589de9cf8@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWOwQ6CMBBEf4Xs2TZtQSqe/A/jAcsCq9JiW4mG8
 O8WOG0mO29mZgjoCQOcsxk8ThTI2ST0IQPT17ZDRk3SoIQqpRI5G8ZoRtbSFwNrnWcJMGTfrDk
 VKtdCF/pYQqJHj5spwVfYIYsRbvsrfO4PNHFNXs2tdwOLvcd6KzNuQs+lrkopZKVz3lHkMa3p8
 EXpXJ6/F1kXuLGwLH9mrhzRxAAAAA==
X-Change-ID: 20261203-mptcp-fixes-for-siocinq-d84237074756
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Zqiang <qiang.zhang@linux.dev>, Paolo Abeni <pabeni@redhat.com>, 
 Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4266; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=cHLKlTFhQqUGDv7RIzVDrzlid6tmCLANIsCw8ha34RU=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIF54bNfMXVlVa3ePqjO89PrzlWuIOtp6vC4WoEm8b84
 wUrpt++0FHKwiDGxSArpsgi3RaZP/N5FW+Jl58FzBxWJpAhDFycAjCRnCpGhvc8vz6w/16uE7tm
 1+HHO+937H1up/u+RKSsKbpvy+W4510MfzgTm/ysrE7nxKww+7Ln7MtFiibTXG7eMonfFDR9omj
 oTUYA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

The goal of this series is to make MPTCP's SIOCINQ fully consistent with
TCP's: both report the number of readable data bytes, excluding the FIN
byte.

Patch 1 fixes mptcp_inq_hint() INT_MAX overflow on passive TFO by using
mptcp_data_avail() instead of ack_seq minus map_seq. A fix for v6.2.

The next patches are for mptcp-next, as they are not urgent:

- Patch 2 adds missing smp_wmb/smp_rmb barriers for rcv_data_fin_seq on
  weakly-ordered architectures. A fix for v5.9.

- Patch 3 extracts the DATA_FIN check of mptcp_pending_data_fin() into a
  helper, for patch 6.

- Patch 4 adds mptcp_inq() that excludes the FIN byte, matching TCP's
  tcp_inq() behavior, and switches SIOCINQ to it. A fix for v5.17.

- Patch 5 uses SOCK_DONE in mptcp_inq_hint(), as tcp_inq_hint() does.

- Patch 6 counts the DATA_FIN in mptcp_inq_hint(), as TCP does with the
  FIN in TCP_CM_INQ.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Changes in v7:
- Patch 1: new, the TFO fix of v6's patch 4 alone, for -net, with the
  Fixes tag of v6.2, where the issue is also visible. The other patches
  are now for mptcp-next. Note: I re-used Geliang's commit message from
  the previous version of patch 6, and kept him as author. I hope that's
  OK. (I removed Paolo's suggested-by because it is no longer something
  he suggested.) After the new fix, patch 6 title had to be modified.
- Patch 3: helper renamed to mptcp_rcv_data_fin_in_seq().
- Patch 4: moved before the mptcp_inq_hint() changes, not to count the
  FIN byte in SIOCINQ again after patch 1.
- Patch 6: the DATA_FIN changes of v6's patch 4.
- Patches 4-6: commit msg: the Packetdrill tests reproducing the issues.
- Link to v6: https://patch.msgid.link/cover.1796101973.git.tanggeliang@kylinos.cn

Changes in v6:
- add patch 2: factor mptcp_data_fin() out of mptcp_pending_data_fin() as
  a standalone preparation.
- patch 4: move the mptcp_data_fin() introduction to patch 2, and drop the
  rcv_data_fin_seq reset in mptcp_disconnect().
- Link to v5: https://patch.msgid.link/cover.1796008859.git.tanggeliang@kylinos.cn

Changes in v5:
- patch 3: check fallback in mptcp_inq_hint
- Link to v4: https://patch.msgid.link/cover.1795863454.git.tanggeliang@kylinos.cn

Changes in v4:
- drop patch 1 "handle ack_seq advancing past rcv_data_fin_seq": revert
  '!before64()' back to '==' in mptcp_pending_data_fin(), the OFO queue
  edge case is not a real issue
- add patch 2 "use SOCK_DONE in mptcp_inq_hint": replace the
  TCP_CLOSE/RCV_SHUTDOWN check with sock_flag(sk, SOCK_DONE), aligning
  with tcp_inq_hint()
- patch 3: use sock_flag(sk, SOCK_DONE) to add FIN byte instead of
  checking TCP_CLOSE/RCV_SHUTDOWN and rcv_fastclose, simplifying the
  condition.
- Link to v3: https://patch.msgid.link/cover.1795396910.git.tanggeliang@kylinos.cn

Changes in v3:
- patch 3: fix Sashiko AI review comment
  avoid comparing ack_seq with unset rcv_data_fin_seq (0)
  check TCP_CLOSE/RCV_SHUTDOWN directly, only call mptcp_data_fin() when
  rcv_data_fin is true, exclude MP_FASTCLOSE from +1
- Link to v2: https://patch.msgid.link/cover.1795348666.git.tanggeliang@kylinos.cn

Changes in v2:
- patch 3: drop mptcp_data_fin_seq(), reuse mptcp_data_fin()
  - u64 return couldn't distinguish "no DATA_FIN" from "DATA_FIN at seq 0"
  - mptcp_inq_hint() checks rcv_data_fin/TCP_CLOSE/RCV_SHUTDOWN first
- Link to v1: https://patch.msgid.link/cover.1795318567.git.tanggeliang@kylinos.cn

---
Geliang Tang (6):
      mptcp: fix TFO SIOCINQ overflow in mptcp_inq_hint
      [mptcp-next] mptcp: add missing memory barriers for rcv_data_fin_seq
      [mptcp-next] mptcp: extract mptcp_rcv_data_fin_in_seq helper
      [mptcp-next] mptcp: add mptcp_inq() for SIOCINQ
      [mptcp-next] mptcp: use SOCK_DONE in mptcp_inq_hint
      [mptcp-next] mptcp: count the DATA_FIN in mptcp_inq_hint

 net/mptcp/options.c  |  1 +
 net/mptcp/protocol.c | 61 ++++++++++++++++++++++++++++++++++------------------
 2 files changed, 41 insertions(+), 21 deletions(-)
---
base-commit: a65588052e99335b9659dff59586854ba0215c81
change-id: 20261203-mptcp-fixes-for-siocinq-d84237074756

Best regards,
--  
Matthieu Baerts (NGI0) <matttbe@kernel.org>

