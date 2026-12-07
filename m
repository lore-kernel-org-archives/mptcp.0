Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796641805;
	b=sCmOLjzOV0mUWVh9QWA+MxW3nOMRFDyM9rtWorzaCoj3YugP/WRdBOqsBstmwbGm/iw5
	 rFx0uS/iPBuOOisHhSILme63IAZ5bVLyEPFM7VO8wgy/q0X9yPCDzQhs4dtgjq6jjb07U
	 7bHL4DbdLbh4GuPxEYSTz4ZKJ3yUDPjw368M03SezyVdXtFDElxTZALsj+eiF2QbH+1UW
	 0nmSw2leo+A9C40d/Z5rVmdIc/5wsILIzsPdT+bX8/yjx5bVccwrZyzLq640jC9CUwJbW
	 ll35wfQlvNJ9BukwIVLQLjjKtS1WIBwB9mI/wRMgw3fh0myR9M8r3jdoM2YKTbbAJkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=x/EZYbITHQn6rOJ1J3X1u/92+zQpfQdYcpft9Y1+BNw=;
	b=5j82piC2JZ7xgb0faMQBf7Pa2QX+cRtMlIj+emliNGcy11/JR0HYVNGvkEqk3/AcPb40
	 gObebtVJGx3GsbyUyyvfjoDF48Ju6N4lA3tMds60RA9JbtKInF70nEP3rDU+N4iStkdJQ
	 9/1TrVKbynmmJxFgAL+vkL6DRkLTSsFRCHC+m1NqOAssCLL726kGyorvY3eszEe3Ac1iC
	 xJjM5zZbcg/OKDQ7nNImmCgEzcAQNJSr65cLOoUJ9rhyrYKLRWdDuu0T3XF5t5zrKLxRT
	 QqhVVkGr8k0M6t1dffbLIzRAxvUDs70VHjWwLLudm4ZRJ0g/9OE6yshDtRrfEbKsG9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PfFEnkq2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79315606A321
	for <mptcp@lists.linux.dev>; Mon,  7 Dec 2026 11:10:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79315606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PfFEnkq2
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso6763317a12.0
        for <mptcp@lists.linux.dev>; Mon, 07 Dec 2026 03:10:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796641803; cv=none;
        d=google.com; s=arc-20260327;
        b=ZasYBOti37Ao2zXcWrHDpc76V3Eud3Q5VOGSvbSEEvSiXPNYOSumox8KXrs5YvtOqE
         lwQpYNTf4XkLGG1NXktO2DTMwjzPAnQJwu5DtV9wr2p5OcHTBunzyn8Marw+Gf1mqeEr
         Lu3WDBdGJWQ6RiVOXCZHqgr8gSCV1IfQztnmoCKYJhvO5gnRxKarsh3Nr6dic+r1mGDN
         uSxVChZNyrLsTvoiuemKPru/6xAtnNJAJvPRE1Me/170b/aIypBbx3w6ORO42aOgFX/v
         nOVh2jJYTme/qb8mtY9u5K+0cY0fI8BpE01d6OcrQhmPKb/jaK4LCwxp+hCQ7vXt0FEw
         sYLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x/EZYbITHQn6rOJ1J3X1u/92+zQpfQdYcpft9Y1+BNw=;
        fh=DmLazcJxybn1iBX7cIBEaRR1stWB7LnCgQua9OOnRY8=;
        b=rHAfPCtgjmR+tgObuNIvXTedtE3LD+sVFzGUVdZcYRgFdDcRNsbmeF5a5W72Pfxsg/
         1dYtedBa8+SX1RTXFI1/mAYlo6jf7RnwLU1qSlSnHBmtdFzhuFXuj0jfAab8g0+4EOdx
         HQxTdetUVl37NmidXM9zW1TdocttkUVkDghuCacklOfz/92Bdt7PJCeUQyzK2OI+zSlL
         UH6qpUxpdoka5JWJiwcnCbFXDKXbjpV1Fbpm2gOA7z8LnVNzUI37MPsXl3tptuzIryI0
         rXqIeogye6SWCf55l3u2pN9trYXIWIe1s6GYINOSFs1UQi4l9jOEVGnqKqzNnuyWsOEn
         htPg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796641803; x=1797246603; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x/EZYbITHQn6rOJ1J3X1u/92+zQpfQdYcpft9Y1+BNw=;
        b=PfFEnkq2OnRX4Dywob9ENqn8cOtTpuSwMolE5whaEg/ZwbcH1DMqZpxUmnZCmra+vO
         wyT3+hPtOA2oAOKtdNWum8Dv9+8m05QhCmIMs5dImSzNlIbzAod36eKWKY2rhlnI7FMm
         spPWZXAM8Rt5rgYL9xDZi8tFoaVS0Ge9Obbiv8gbSikjpyEotp27Leey1+GHxEj5zGJs
         duvYxh+z9XXfbgoOYDhlMBan6VL6fQ24ZEKz1omqitdTHuy5q+6ephm2L9WRTVT1a1zn
         SG6g/wuW4qukp969qKBk8cXu9Yd0FQT+fW7Gwa5W4fpKW/YckQz3mZYv+Iq3l49lMv3c
         nwWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796641803; x=1797246603;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x/EZYbITHQn6rOJ1J3X1u/92+zQpfQdYcpft9Y1+BNw=;
        b=fmT162j9JZzob7IzifJiuu8OLcVZs5daP5YeJx/hn0/o5QyR/RHOx1DapljX04pb5x
         1saHrj64FjBfy5EmYaadAYJ2HL59e2pwwKxT487TNLbKzkH0bghfbYsNjl1/4YiWP/mA
         3Cjj8yibrUoB3bANkmbf0+EuyBfvKiACGOPSgWx/CQKhISyPC0miC32BarakwKlnK9M8
         cwYtGbASO5m56+9HVCgfF53eaxD2TPFJ01Cnp9k+dJ85FWdbDtX0aL+Zki5hXw3Vhre7
         Fat7amflYY8IT00cgTIwv7NdO9pJ2xZy5Oh+YS/paU7t8j43GZ8g7aSgo6/vIW9A6V7T
         Xgvg==
X-Forwarded-Encrypted: i=1; AL+hErETIHpsRzVFBwGVETtC6rvFmxj5VemO/6MhQpCVSSjYfpRdVPobXTtjJ/G5j12xJH8O6XpTyg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+zlwQ6NL0yXLuXXnwF4mTa7s9DxJapF2qL/+kENbasIL90UgxV
	tCFSwYdtps5uZVNSC9eW9SKOCZIiEd/qZYlcoZMbxt+Pu3VrsAnxSpDJ7veu4oLs9s04oaWUlhg
	+u2sThFXtEuxishGL0PHtK13jecGN7ik=
X-Gm-Gg: AZFdTZeTHKVTWfmh1vbUyt3XXE1aBW4plDjyVeoSbs2N0zdbBRLUrDkJB5cX95yX44T
	fKDJERBMkaedpl/YkLcbTOVzt41XIzncjWDrGCA63uc7fAOiv6W09qjktOY98PJhBLY8RMydgdb
	qzIKJnWQObLO2EAG4Ke2/whaMUEnHWpXC2N6iRFE8QAD5Jzd4WGwHj4/hY5VLS6uucPPwUFc0CW
	CwPTI1rf+u5UZbOLHU625zYvTH6Abx4e22kCKZp2bLRdi9hm+Q/t7rpnzfb//xhv/fkd0MMQmYc
	E+dFjQhjuFV+g1FCDXgrRPQmNxs1aqgnU28QU/NdT8vbo5rmXb40i3tOwzHkfDKg8TV8Xx3Ach7
	Gc1aUIo6Lqub+hZV9By56FhRIYVJOX4q2XlB6VXvZJ4qEkZlUvnUs1Z7R+Ifoa/ewJg8Isk8Wl7
	KhttFpoR/UcUiqPFg=
X-Received: by 2002:a17:907:944d:b0:c55:27b1:2dfd with SMTP id
 a640c23a62f3a-c5527b1325amr341768066b.15.1796641802570; Mon, 07 Dec 2026
 03:10:02 -0800 (PST)
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205172057.53933-2-bestswngs@gmail.com> <CAAVpQUDV5kNyQbcQk2RsOeR5h8xJiQMo0yEdU-2cvXpoaKxcsQ@mail.gmail.com>
In-Reply-To: <CAAVpQUDV5kNyQbcQk2RsOeR5h8xJiQMo0yEdU-2cvXpoaKxcsQ@mail.gmail.com>
From: Weiming Shi <bestswngs@gmail.com>
Date: Mon, 7 Dec 2026 19:09:25 +0800
X-Gm-Features: Aa3M54psPZ9Xq-SXfnPea0Ns1_WQVAegqq5I8Xgv4wnEEiEzAYjKhY0v-Mu3r64
Message-ID: <CANgPUi0EoeBv7tukRpp6P6vMtU5Os5f20+TAWneQXM1ftu3NHw@mail.gmail.com>
Subject: Re: [PATCH net v2] net: init sk_refcnt, sk_state, sk_bpf_storage on clone
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Willem de Bruijn <willemb@google.com>, Neal Cardwell <ncardwell@google.com>, 
	Matthieu Baerts <matttbe@kernel.org>, Mat Martineau <martineau@kernel.org>, 
	Geliang Tang <geliang@kernel.org>, Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, 
	Xin Long <lucien.xin@gmail.com>, netdev@vger.kernel.org, mptcp@lists.linux.dev, 
	linux-sctp@vger.kernel.org, bpf@vger.kernel.org, co+c4bff1ab7d214997@bugs.sh, 
	Xiang Mei <xmei5@asu.edu>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Kuniyuki Iwashima <kuniyu@google.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=887=E6=
=97=A5=E5=91=A8=E4=B8=80 12:25=E5=86=99=E9=81=93=EF=BC=9A
>
> On Sat, Dec 5, 2026 at 9:21=E2=80=AFAM Weiming Shi <bestswngs@gmail.com> =
wrote:
> >
> > sk_clone() allocates newsk via sk_prot_alloc() without __GFP_ZERO. With
> > init_on_alloc off, sk_refcnt, sk_state, and sk_bpf_storage are
> > uninitialized in security_sk_alloc(). sock_copy() skips sk_refcnt and
> > calls security_sk_clone() while newsk is still half-initialized and
> > newsk->sk_bpf_storage still points to the parent's storage. Early BPF
> > hooks can call bpf_sk_storage_get() on newsk. It shifts by sk_state in
> > sk_fullsock(), dereferences sk_bpf_storage, and calls
> > refcount_inc_not_zero(&newsk->sk_refcnt). Uninitialized sk_refcnt can
> > cause early free after sk_clone() sets it to 2, or refcount saturation
> > and underflow in sock_put():
> >
> >   refcount_t: underflow; use-after-free.
> >   kernel BUG at lib/refcount.c:37!
> >   Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
> >   RIP: 0010:refcount_warn_saturate (lib/refcount.c:37)
> >   Call Trace:
> >    <IRQ>
> >    bpf_sk_storage_get_tracing (net/core/bpf_sk_storage.c:261)
> >    bpf_prog_f686ef25e9cfe862_skst_fe+0x83/0xd3
> >    bpf_trampoline_6442635922+0x4c/0xb4
> >    sk_filter_charge (net/core/filter.c:1255)
> >    sk_clone (net/core/sock.c:2594)
> >    inet_csk_clone_lock (net/ipv4/inet_connection_sock.c:1217)
> >    tcp_create_openreq_child (net/ipv4/tcp_minisocks.c:550)
> >    tcp_v4_syn_recv_sock (net/ipv4/tcp_ipv4.c:1700)
> >    tcp_check_req (net/ipv4/tcp_minisocks.c:934)
> >    tcp_v4_rcv (net/ipv4/tcp_ipv4.c:2173)
> >   Kernel panic - not syncing: Fatal exception
> >
> > Initialize sk_refcnt, sk_state, and sk_bpf_storage in sk_prot_alloc()
> > when __GFP_ZERO is not set. Remove the conditional refcount_set() in
> > bpf_sk_storage_clone().  Move security_sk_clone() out of sock_copy() to
> > after the clone is initialized and before it is exposed: before
> > security_inet_csk_clone() in inet_csk_clone_lock() and
> > mptcp_sk_clone_init(), and before sctp_sock_migrate() in
> > sctp_clone_sock().
> >
> > Fixes: 30897832d8b9 ("bpf: Allow local storage to be used from LSM prog=
rams")
> > Reported-by: <co+c4bff1ab7d214997@bugs.sh>
> > Assisted-by: LLM
>
> This tag is obsolete.

Will remove it in v3.

>
>
> > Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> > ---
> > v2:
> >   - Move security_sk_clone() out of sock_copy() into inet_csk_clone_loc=
k(),
> >     mptcp_sk_clone_init(), and sctp_clone_sock() (Kuniyuki Iwashima). P=
lace
> >     it before sctp_sock_migrate() in sctp_clone_sock(), since migration
> >     already exposes and unlocks newsk via assoc->base.sk.
> >   - Document the caller requirement in sk_clone().
> > v1: https://lore.kernel.org/netdev/20261202185641.4035600-2-bestswngs@g=
mail.com/
> >
> >  include/net/bpf_sk_storage.h    |  7 +++++++
> >  net/core/bpf_sk_storage.c       |  7 -------
> >  net/core/sock.c                 | 12 ++++++++----
> >  net/ipv4/inet_connection_sock.c |  1 +
> >  net/mptcp/protocol.c            |  1 +
> >  net/sctp/socket.c               |  2 ++
> >  6 files changed, 19 insertions(+), 11 deletions(-)
> >
> > diff --git a/include/net/bpf_sk_storage.h b/include/net/bpf_sk_storage.=
h
> > index 2926f1f00d65..6435c319ef11 100644
> > --- a/include/net/bpf_sk_storage.h
> > +++ b/include/net/bpf_sk_storage.h
> > @@ -29,6 +29,10 @@ struct sk_buff;
> >  struct nlattr;
> >
> >  #ifdef CONFIG_BPF_SYSCALL
> > +static inline void bpf_sk_storage_init(struct sock *sk)
> > +{
> > +       RCU_INIT_POINTER(sk->sk_bpf_storage, NULL);
> > +}
> >  int bpf_sk_storage_clone(const struct sock *sk, struct sock *newsk);
> >  struct bpf_sk_storage_diag *
> >  bpf_sk_storage_diag_alloc(const struct nlattr *nla_stgs);
> > @@ -38,6 +42,9 @@ int bpf_sk_storage_diag_put(struct bpf_sk_storage_dia=
g *diag,
> >                             int stg_array_type,
> >                             unsigned int *res_diag_size);
> >  #else
> > +static inline void bpf_sk_storage_init(struct sock *sk)
> > +{
> > +}
> >  static inline int bpf_sk_storage_clone(const struct sock *sk,
> >                                        struct sock *newsk)
> >  {
> > diff --git a/net/core/bpf_sk_storage.c b/net/core/bpf_sk_storage.c
> > index 1c59300af05c..02203b89e16e 100644
> > --- a/net/core/bpf_sk_storage.c
> > +++ b/net/core/bpf_sk_storage.c
> > @@ -164,13 +164,6 @@ int bpf_sk_storage_clone(const struct sock *sk, st=
ruct sock *newsk)
> >         if (!sk_storage || hlist_empty(&sk_storage->list))
> >                 goto out;
> >
> > -       /*
> > -        * The maps lead to newsk as soon as an element is linked, but
> > -        * sk_clone() sets sk_refcnt only later.  Until then it holds w=
hatever
> > -        * the slab object held before: no reference can be had yet.
> > -        */
> > -       refcount_set(&newsk->sk_refcnt, 0);
> > -
> >         hlist_for_each_entry_rcu(selem, &sk_storage->list, snode) {
> >                 struct bpf_local_storage_elem *copy_selem;
> >                 struct bpf_local_storage_map *smap;
>
> Why are these churn still needed ?

Sorry, I forgot to explain this in the commit message.

bpf_sk_storage_init() was only to avoid #ifdef CONFIG_BPF_SYSCALL in
sk_prot_alloc(), and zeroing sk_refcnt in sk_prot_alloc() made this
refcount_set() redundant. I can drop the bpf_sk_storage.{h,c} changes in
v3 and use #ifdef in sk_prot_alloc() instead.

>
>
> > diff --git a/net/core/sock.c b/net/core/sock.c
> > index 5675053625e6..a4c0075aa4c4 100644
> > --- a/net/core/sock.c
> > +++ b/net/core/sock.c
> > @@ -2262,7 +2262,6 @@ static void sock_copy(struct sock *nsk, const str=
uct sock *osk)
> >
> >  #ifdef CONFIG_SECURITY_NETWORK
> >         nsk->sk_security =3D sptr;
> > -       security_sk_clone(osk, nsk);
> >  #endif
> >  }
> >
> > @@ -2283,6 +2282,11 @@ static struct sock *sk_prot_alloc(struct proto *=
prot, gfp_t priority,
> >                 sk =3D kmalloc(prot->obj_size, priority);
> >
> >         if (sk !=3D NULL) {
> > +               if (!(priority & __GFP_ZERO)) {
> > +                       refcount_set(&sk->sk_refcnt, 0);
> > +                       WRITE_ONCE(sk->sk_state, 0);
> > +                       bpf_sk_storage_init(sk);
> > +               }
>
> Same.

I tested a kernel with only security_sk_clone() moved and
init_on_alloc=3D0. security_sk_alloc() right below still runs before
sock_copy(), so an lsm/sk_alloc_security prog calling
bpf_sk_storage_get() hits uninitialized sk_state/sk_refcnt/sk_bpf_storage,
or a dangling sk_bpf_storage on a recycled tcp_sock:

  BUG: KASAN: slab-use-after-free in bpf_sk_storage_get+0x5ae/0x690
  Call Trace:
    <IRQ>
    bpf_sk_storage_get+0x5ae/0x690
    bpf_prog_1d4816f59791fee8_check_sk_alloc+0x43/0x60
    bpf_trampoline_6442564797+0x65/0xfd
    security_sk_alloc+0x168/0x230
    sk_prot_alloc+0x122/0x280
    sk_clone+0x81/0x1800
    inet_csk_clone_lock+0x37/0x7b0

Also in sk_clone(), sk_filter_charge() runs before
bpf_sk_storage_clone(), where 22f100bd0134 zeroes newsk->sk_refcnt only
if the parent has sk_storage. Our fentry/sk_filter_charge reproducer
still panics on refcount underflow unless sk_refcnt is zeroed earlier.

>
>
> >                 if (security_sk_alloc(sk, family, priority))
> >                         goto out_free;
> >
> > @@ -2507,6 +2511,8 @@ static void sk_init_common(struct sock *sk)
> >   *
> >   * If @lock is true, the clone is locked by bh_lock_sock(), and
> >   * caller must unlock socket even in error path by bh_unlock_sock().
> > + * Caller must call security_sk_clone() once the clone is initialized
> > + * and before exposing it to concurrent readers.
> >   */
>
> No need to add doc.

Ok, will drop it in v3

Thanks,
Weiming
