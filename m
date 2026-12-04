Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420698;
	b=bG0sp5NPYGTxJl/oqhEvOd+HZwQgZhn5ejPswI4bjrpKCx4779ZYI/GITvntRhEwe4lW
	 wHH5d6P20GlznZTIJUwL1w5Ka7HVMdiQAIyxxHdoTbPu3yCiki4VO3xx8e8EIAWNbjThp
	 Ts9RPcS4WSoXbqxxijLzgb3/sjOF+qwiSbWSxZH24hin77nfDLiYDvKmVcT86NpPijCiQ
	 k5SWlYhDYwl1TcIBbwcvstHwqTdc8SDurZW5T1lGt8MahLU1mACC3cmsLkkI47EEg+d0j
	 8hJjZDYVHGDjd2PSzoLHGkKTCLaxLvWeB8lP4hJk25/KBSrDeKppdjUQEx9468xURrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420698;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=DKzlqd/HZju9T7wkKQx/1fAqGYVX1Q1cirdpRthqR0M=;
	b=wGypbIhZN08DGFdpByeLyq//pycJ5Jyvb8bEqQA3lod2iZfvy+gSOkaOxDrg+QnkVwOn
	 /53LQKdRceWOikCTeFOpm9WPnkBlcLPPsKK87kARqd32Rb1pM4tbn/GxGghA6Eo6CPscH
	 AAbJSNXhZfshHU94orxUyqg1rC7kReHKVoYWuTrC+D2asqhj/NgCTRoPSUOddY64c62GZ
	 0VR3VJZDCXhlM4lDirzHQhiOl1RmnNJjX6thRaSQYFKjDOwSCcPjNEP8Ded3CKfUvwt9R
	 lbhuOuBkiJ1RVSjGYn62AyNFT/IiPNUGNFRVAgB1fs0jDXuiK14RxAKQhLXnxn3buiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bC5k6KcC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69D98606A322;
	Fri,  4 Dec 2026 21:44:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bC5k6KcC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6FE91F00A06;
	Fri,  4 Dec 2026 21:44:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420698;
	bh=DKzlqd/HZju9T7wkKQx/1fAqGYVX1Q1cirdpRthqR0M=;
	h=From:Subject:Date:To:Cc;
	b=bC5k6KcC07+W+AV5IMhF511KB/LNyE0+H1MbTudHcPiVZT59XHHeT+mMnSnsFc+kI
	 wAEyu0XZvlkLSzEzy3FL8wbGVkP7p4cyXdJ/VTnzNTiAviYBJ7fEN5UetLdIbFLLT7
	 5FojuaIj0S4HMrxrkcmq5OlB8n4p4dx1WBZLEXahRlwNtNbZ8YGhf3wn3mYizY/ByM
	 GiaRMUMpNUml2k5QZgnmYyBS5IQPShg0QnuxWVIRnfBBMhHvJUhmQCEvwnJ8w8Zdq9
	 Lzbe9ISoyFvmgITpjBo/8fl1KceZUEpUvHaZokOomUIssoSKB2sWAuZAhnMiKv4z3k
	 WF6+nTwXZSBkg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Subject: [PATCH net-next 00/10] mptcp: misc improvements for v7.5
Date: Fri, 04 Dec 2026 22:44:32 +0100
Message-Id: <20261204-net-next-mptcp-misc-feat-7-5-v1-0-1449de51adae@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zWMQQrCMBBFr1Jm7UA62iheRbqIcaIjNIbMKIXSu
 xsVF3/x+Ly3gHIVVjh2C1R+icojN+g3HcRbyFdGuTQGcuR7cjvMbG2z4VQsFpxEIyYOhnscMHn
 22wPRQC5AS5TKSeZv/gR/E8bfo8/znaN96rCub+S8RdyKAAAA
X-Change-ID: 20261204-net-next-mptcp-misc-feat-7-5-f6e63822520a
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Yonglong Li <liyonglong@chinatelecom.cn>, Shuah Khan <shuah@kernel.org>, 
 Florian Westphal <fw@strlen.de>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 linux-kselftest@vger.kernel.org, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Josef Bacik <josef@toxicpanda.com>, Quanye Yang <quanyeyang@proton.me>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 linux-trace-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>, 
 Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2613; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=GnmmFTYg2sPMQEEYvoYDrRoriYiIqNF96s/6RDWDNzc=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKFTfzmmbCq2q1nYz32e5v2d/XUx2HTTwbH7rwoxykuK
 Jr/021FRykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwETYOBj+J8qk/i97Y8x1UTez
 R/K6g+xGz54nPzsnTXgqqnTLXyTkCSPDAylnAXav7g+dqW8W3LrQVSyeu17NsWP5nVcq/Fan3z9
 nBAA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

Here are some unrelated improvements for MPTCP and its selftests:

- Patches 1-4: make sure RM_ADDR are not lost when receiving or sending
  them, e.g. when they are close to each other or to an ADD_ADDR. These
  are non-urgent fixes for issues found by code inspection or during a
  review, that can be backported if needed.

- Patch 5: annotate lockless access to msk->scaling_ratio, reported by
  KCSAN.

- Patch 6: print the right netns name when dumping stats in the
  selftests.

- Patches 7-8: fix unlikely issues in the sockopt selftests, when read()
  returns partial chunks, or the connection is closed early, but that
  silence quite a few Sashiko reports when modifying this file.

- Patch 9: add a new msk_is_mptcp() helper, that will be used to add
  MPTCP support to BPF sockmap and Landlock. Sending it now to avoid
  conflicts in a future merge window.

- Patch 10: print stats before closing the socket in case of poll
  timeout in the selftests, to help debugging such issues.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Geliang Tang (1):
      mptcp: add msk_is_mptcp() helper

Josef Bacik (3):
      mptcp: pm: work on a copy of the received RM_ADDR list
      mptcp: pm: don't drop an RM_ADDR behind a pending one
      mptcp: pm: don't drop an RM_ADDR because of an ADD_ADDR

Matthieu Baerts (NGI0) (3):
      mptcp: pm: keep an RM_ADDR when computing the MSS
      selftests: mptcp: join: dump stats with right title
      selftests: mptcp: print stats before socket closure

Quanye Yang (3):
      mptcp: annotate lockless access to msk->scaling_ratio
      selftests: mptcp: sockopt: pass total bytes to do_getsockopts
      selftests: mptcp: sockopt: drop unreachable FIN accounting

 include/net/mptcp.h                               | 12 +++++++
 include/trace/events/mptcp.h                      |  2 +-
 net/mptcp/options.c                               | 12 +++++--
 net/mptcp/pm.c                                    | 38 +++++++++++++++++------
 net/mptcp/protocol.c                              | 11 +++++--
 net/mptcp/protocol.h                              |  9 ++++--
 tools/testing/selftests/net/mptcp/mptcp_connect.c | 15 +++++++++
 tools/testing/selftests/net/mptcp/mptcp_join.sh   |  2 +-
 tools/testing/selftests/net/mptcp/mptcp_sockopt.c | 15 +++------
 9 files changed, 86 insertions(+), 30 deletions(-)
---
base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d
change-id: 20261204-net-next-mptcp-misc-feat-7-5-f6e63822520a

Best regards,
--  
Matthieu Baerts (NGI0) <matttbe@kernel.org>

